import 'dart:math';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../features/shared/data/app_database.dart';
import '../../features/shared/data/providers.dart';
import '../../features/shared/data/repositories.dart';
import '../../features/recommendation/domain/recommendation_models.dart';

final cloudSyncServiceProvider = Provider<CloudSyncService>((ref) {
  return CloudSyncService(ref.watch(appDatabaseProvider));
});

enum SyncScope {
  voteOnly,
  catalog,
  history,
  all;

  static SyncScope fromName(String value) => SyncScope.values.firstWhere(
    (item) => item.name == value,
    orElse: () => SyncScope.all,
  );
}

enum SyncConflictStrategy {
  localWins,
  remoteWins,
  updatedAtWins;

  static SyncConflictStrategy fromName(String value) =>
      SyncConflictStrategy.values.firstWhere(
        (item) => item.name == value,
        orElse: () => SyncConflictStrategy.updatedAtWins,
      );
}

enum CloudConnectionState {
  notConfigured,
  signedOut,
  connected,
  syncing,
  failed;

  static CloudConnectionState fromName(String value) =>
      CloudConnectionState.values.firstWhere(
        (item) => item.name == value,
        orElse: () => CloudConnectionState.notConfigured,
      );
}

enum AuthIdentityKind {
  local,
  anonymous,
  email;

  static AuthIdentityKind fromName(String value) =>
      AuthIdentityKind.values.firstWhere(
        (item) => item.name == value,
        orElse: () => AuthIdentityKind.local,
      );
}

class AuthIdentity {
  const AuthIdentity({
    required this.kind,
    this.userId,
    this.email,
    this.localDeviceId,
  });

  final AuthIdentityKind kind;
  final String? userId;
  final String? email;
  final String? localDeviceId;
}

class CloudSyncStatus {
  const CloudSyncStatus({
    required this.success,
    required this.message,
    this.state = CloudConnectionState.notConfigured,
    this.userId,
    this.syncedAt,
  });

  final bool success;
  final String message;
  final CloudConnectionState state;
  final String? userId;
  final DateTime? syncedAt;
}

class VoteRoomSettings {
  const VoteRoomSettings({
    this.title = 'EatWise 饭局',
    this.budget,
    this.maxDistanceKm,
    this.candidateCount,
    this.expiresIn = const Duration(hours: 6),
    this.allowNewCandidates = false,
  });

  final String title;
  final int? budget;
  final double? maxDistanceKm;
  final int? candidateCount;
  final Duration expiresIn;
  final bool allowNewCandidates;

  DateTime expiresAt(DateTime now) => now.add(expiresIn);
}

class RemoteVoteRoom {
  const RemoteVoteRoom({
    required this.remoteId,
    required this.roomCode,
    required this.shareLink,
    required this.optionIdsByTargetId,
  });

  final String remoteId;
  final String roomCode;
  final String shareLink;
  final Map<String, String> optionIdsByTargetId;
}

class RemoteVoteOption {
  const RemoteVoteOption({
    required this.remoteOptionId,
    required this.candidate,
  });

  final String remoteOptionId;
  final RecommendationCandidate candidate;
}

class RemoteRoomSnapshot {
  const RemoteRoomSnapshot({
    required this.remoteId,
    required this.roomCode,
    required this.title,
    required this.options,
  });

  final String remoteId;
  final String roomCode;
  final String title;
  final List<RemoteVoteOption> options;
}

class RemoteVoteResult {
  const RemoteVoteResult({
    required this.optionId,
    required this.title,
    required this.voteCount,
    required this.averageScore,
    required this.rejectCount,
    required this.finalScore,
  });

  final String optionId;
  final String title;
  final int voteCount;
  final double averageScore;
  final int rejectCount;
  final double finalScore;
}

class RemoteVoteAggregator {
  const RemoteVoteAggregator();

  List<RemoteVoteResult> aggregate(
    Map<String, Map<String, dynamic>> options,
    List<Map<String, dynamic>> votes,
  ) {
    final results = <RemoteVoteResult>[];
    for (final entry in options.entries) {
      final optionVotes = votes
          .where((item) => item['option_id']?.toString() == entry.key)
          .toList();
      final scores = optionVotes
          .map((item) => (item['score'] as num?)?.toDouble())
          .whereType<double>()
          .toList();
      final rejects = optionVotes
          .where((item) => item['is_rejected'] == true)
          .length;
      final average = scores.isEmpty
          ? 0.0
          : scores.reduce((a, b) => a + b) / scores.length;
      final price = (entry.value['price'] as num?)?.toDouble();
      final distance = (entry.value['distance_km'] as num?)?.toDouble();
      final distanceAdvantage = distance == null
          ? 0.2
          : (1 / (1 + distance)).clamp(0, 1).toDouble();
      final budgetAdvantage = price == null
          ? 0.2
          : (1 / (1 + price / 50)).clamp(0, 1).toDouble();
      results.add(
        RemoteVoteResult(
          optionId: entry.key,
          title: entry.value['title']?.toString() ?? '候选项',
          voteCount: optionVotes.length,
          averageScore: average,
          rejectCount: rejects,
          finalScore:
              average - rejects * 2 + distanceAdvantage + budgetAdvantage,
        ),
      );
    }
    results.sort((a, b) => b.finalScore.compareTo(a.finalScore));
    return results;
  }
}

class CloudAuthService {
  CloudAuthService(this._db);

  final AppDatabase _db;
  SupabaseClient? _cachedClient;
  String? _cacheKey;

  Future<SupabaseClient?> client() async {
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingle();
    final url = pref.supabaseUrl?.trim();
    final key = pref.supabaseAnonKey?.trim();
    if (pref.cloudSyncEnabled != true ||
        url == null ||
        url.isEmpty ||
        key == null ||
        key.isEmpty) {
      await _updateState(CloudConnectionState.notConfigured);
      return null;
    }
    final cacheKey = '$url::$key';
    if (_cachedClient == null || _cacheKey != cacheKey) {
      _cachedClient = SupabaseClient(url, key);
      _cacheKey = cacheKey;
    }
    return _cachedClient;
  }

  Future<User?> ensureAnonymousSession() async {
    final supabase = await client();
    if (supabase == null) return null;
    final current = supabase.auth.currentUser;
    if (current != null) {
      await _updateState(
        CloudConnectionState.connected,
        userId: current.id,
        identityKind: current.email?.isNotEmpty == true
            ? AuthIdentityKind.email
            : AuthIdentityKind.anonymous,
        email: current.email,
      );
      return current;
    }
    try {
      await _updateState(CloudConnectionState.signedOut);
      final response = await supabase.auth.signInAnonymously();
      final user = response.user;
      await _updateState(
        user == null
            ? CloudConnectionState.signedOut
            : CloudConnectionState.connected,
        userId: user?.id,
        identityKind: user == null
            ? AuthIdentityKind.local
            : AuthIdentityKind.anonymous,
        email: user?.email,
      );
      return user;
    } catch (error) {
      await _updateState(CloudConnectionState.failed, error: '$error');
      rethrow;
    }
  }

  Future<AuthIdentity> currentIdentity() async {
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingle();
    final supabase = await client();
    final user = supabase?.auth.currentUser;
    if (user != null) {
      final kind = user.email?.isNotEmpty == true
          ? AuthIdentityKind.email
          : AuthIdentityKind.anonymous;
      await _updateState(
        CloudConnectionState.connected,
        userId: user.id,
        identityKind: kind,
        email: user.email,
      );
      return AuthIdentity(
        kind: kind,
        userId: user.id,
        email: user.email,
        localDeviceId: pref.localDeviceId,
      );
    }
    return AuthIdentity(
      kind: AuthIdentityKind.fromName(pref.authIdentityKind),
      userId: pref.cloudUserId,
      email: pref.authEmail,
      localDeviceId: pref.localDeviceId,
    );
  }

  Future<void> requestEmailOtp(String email) async {
    final supabase = await client();
    if (supabase == null) {
      throw StateError('请先配置 Supabase。');
    }
    await supabase.auth.signInWithOtp(email: email.trim());
    await _updateState(
      CloudConnectionState.signedOut,
      email: email.trim(),
      identityKind: AuthIdentityKind.email,
    );
  }

  Future<void> signOut() async {
    final supabase = await client();
    await supabase?.auth.signOut();
    await _updateState(
      CloudConnectionState.signedOut,
      identityKind: AuthIdentityKind.local,
    );
  }

  Future<void> _updateState(
    CloudConnectionState state, {
    String? userId,
    String? error,
    AuthIdentityKind? identityKind,
    String? email,
  }) {
    return (_db.update(
      _db.userPreferences,
    )..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId))).write(
      UserPreferencesCompanion(
        cloudConnectionState: Value(state.name),
        cloudUserId: userId == null ? const Value.absent() : Value(userId),
        authIdentityKind: identityKind == null
            ? const Value.absent()
            : Value(identityKind.name),
        authEmail: email == null ? const Value.absent() : Value(email),
        lastSyncError: error == null ? const Value.absent() : Value(error),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}

class CloudSyncService {
  CloudSyncService(this._db) : _auth = CloudAuthService(_db);

  final AppDatabase _db;
  final CloudAuthService _auth;

  Future<SupabaseClient?> _client() async {
    return _auth.client();
  }

  Future<User?> ensureAnonymousSession() => _auth.ensureAnonymousSession();

  Future<AuthIdentity> currentIdentity() => _auth.currentIdentity();

  Future<void> requestEmailOtp(String email) => _auth.requestEmailOtp(email);

  Future<void> signOut() => _auth.signOut();

  Future<CloudSyncStatus> restoreSession() async {
    final identity = await currentIdentity();
    if (identity.userId == null) {
      return const CloudSyncStatus(
        success: false,
        state: CloudConnectionState.signedOut,
        message: '当前没有可恢复的云端会话，本地功能仍可使用。',
      );
    }
    await _setCloudState(
      CloudConnectionState.connected,
      userId: identity.userId,
      identityKind: identity.kind,
      email: identity.email,
    );
    return CloudSyncStatus(
      success: true,
      state: CloudConnectionState.connected,
      userId: identity.userId,
      message: '已恢复云端身份。',
    );
  }

  Future<CloudSyncStatus> retryFailed() async {
    final failed = await CloudSyncLogRepository(_db).getFailed(limit: 1);
    if (failed.isNotEmpty) {
      await CloudSyncLogRepository(_db).incrementRetry(failed.first.id);
    }
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingle();
    return syncNow(
      scope: SyncScope.fromName(pref.syncScope),
      conflictStrategy: SyncConflictStrategy.fromName(
        pref.syncConflictStrategy,
      ),
    );
  }

  Future<void> resolveConflict(String conflictId, String resolution) async {
    final repo = CloudConflictRepository(_db);
    final row = await (_db.select(
      _db.cloudConflicts,
    )..where((tbl) => tbl.id.equals(conflictId))).getSingleOrNull();
    if (row == null) return;
    if (resolution == 'remote') {
      final payload = jsonDecode(row.remotePayloadJson);
      if (payload is Map) {
        final map = payload.map(
          (key, value) => MapEntry(key.toString(), value),
        );
        if (row.objectType == 'restaurant') {
          await _mergeRemoteRestaurant(map, SyncConflictStrategy.remoteWins);
        } else if (row.objectType == 'food') {
          await _mergeRemoteFood(map, SyncConflictStrategy.remoteWins);
        } else if (row.objectType == 'mealRecord') {
          await _mergeRemoteRecord(map, SyncConflictStrategy.remoteWins);
        }
      }
    }
    await repo.resolve(conflictId, resolution);
  }

  Future<void> softDelete({
    required String objectType,
    required String objectId,
  }) async {
    final now = DateTime.now();
    if (objectType == 'restaurant') {
      await (_db.update(
        _db.restaurants,
      )..where((tbl) => tbl.id.equals(objectId))).write(
        RestaurantsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
    } else if (objectType == 'food') {
      await (_db.update(
        _db.foodItems,
      )..where((tbl) => tbl.id.equals(objectId))).write(
        FoodItemsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
    } else if (objectType == 'mealRecord') {
      await (_db.update(
        _db.mealRecords,
      )..where((tbl) => tbl.id.equals(objectId))).write(
        MealRecordsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
    }
  }

  Future<CloudSyncStatus> syncNow({
    SyncScope scope = SyncScope.all,
    SyncConflictStrategy conflictStrategy = SyncConflictStrategy.updatedAtWins,
  }) async {
    String? logId;
    final logRepository = CloudSyncLogRepository(_db);
    final client = await _client();
    if (client == null) {
      return const CloudSyncStatus(
        success: false,
        state: CloudConnectionState.notConfigured,
        message: '请先在设置中启用云同步并填写 Supabase URL 和 anon key。',
      );
    }
    final user = await ensureAnonymousSession();
    if (user == null) {
      return const CloudSyncStatus(
        success: false,
        state: CloudConnectionState.signedOut,
        message: '云端匿名身份创建失败。',
      );
    }
    logId = await logRepository.start(
      operation: 'syncNow',
      scope: scope.name,
      conflictStrategy: conflictStrategy.name,
      message: '开始云同步',
    );
    final identityKind = user.email?.isNotEmpty == true
        ? AuthIdentityKind.email
        : AuthIdentityKind.anonymous;
    await _setCloudState(
      CloudConnectionState.syncing,
      userId: user.id,
      identityKind: identityKind,
      email: user.email,
    );

    try {
      if (scope == SyncScope.catalog || scope == SyncScope.all) {
        await _syncRestaurants(client, user.id, conflictStrategy);
        await _syncFoodItems(client, user.id, conflictStrategy);
      }
      if (scope == SyncScope.history || scope == SyncScope.all) {
        await _syncMealRecords(client, user.id, conflictStrategy);
      }
      final syncedAt = DateTime.now();
      await _setCloudState(
        CloudConnectionState.connected,
        userId: user.id,
        identityKind: identityKind,
        email: user.email,
        syncedAt: syncedAt,
      );
      final counts = await _syncCounts();
      final status = CloudSyncStatus(
        success: true,
        state: CloudConnectionState.connected,
        userId: user.id,
        syncedAt: syncedAt,
        message: '已同步 ${counts.$1} 个餐厅、${counts.$2} 个菜品、${counts.$3} 条历史记录。',
      );
      await logRepository.finish(logId, success: true, message: status.message);
      return status;
    } catch (error) {
      await _setCloudState(
        CloudConnectionState.failed,
        userId: user.id,
        identityKind: identityKind,
        email: user.email,
        error: '$error',
      );
      final status = CloudSyncStatus(
        success: false,
        state: CloudConnectionState.failed,
        userId: user.id,
        message: '同步失败：$error',
      );
      await logRepository.finish(
        logId,
        success: false,
        message: status.message,
        errorType: error.runtimeType.toString(),
      );
      return status;
    }
  }

  Future<void> _syncRestaurants(
    SupabaseClient client,
    String ownerId,
    SyncConflictStrategy strategy,
  ) async {
    final restaurants = await _db.select(_db.restaurants).get();
    final remote = await client
        .from('restaurants')
        .select()
        .eq('owner_id', ownerId);
    for (final item in remote) {
      await _mergeRemoteRestaurant(item, strategy);
    }
    await client
        .from('restaurants')
        .upsert(
          restaurants.map((item) => _restaurantPayload(item, ownerId)).toList(),
        );
  }

  Future<void> _syncFoodItems(
    SupabaseClient client,
    String ownerId,
    SyncConflictStrategy strategy,
  ) async {
    final foods = await _db.select(_db.foodItems).get();
    final remote = await client
        .from('food_items')
        .select()
        .eq('owner_id', ownerId);
    for (final item in remote) {
      await _mergeRemoteFood(item, strategy);
    }
    await client
        .from('food_items')
        .upsert(foods.map((item) => _foodPayload(item, ownerId)).toList());
  }

  Future<void> _syncMealRecords(
    SupabaseClient client,
    String ownerId,
    SyncConflictStrategy strategy,
  ) async {
    final records = await _db.select(_db.mealRecords).get();
    final remote = await client
        .from('meal_records')
        .select()
        .eq('owner_id', ownerId);
    for (final item in remote) {
      await _mergeRemoteRecord(item, strategy);
    }
    await client
        .from('meal_records')
        .upsert(records.map((item) => _recordPayload(item, ownerId)).toList());
  }

  Future<RemoteVoteRoom?> createRemoteVoteRoom({
    required String title,
    required List<VoteOptionDraft> options,
    VoteRoomSettings? settings,
  }) async {
    final client = await _client();
    if (client == null) return null;
    final user = await ensureAnonymousSession();
    if (user == null) return null;
    final roomSettings = settings ?? VoteRoomSettings(title: title);
    final now = DateTime.now();
    final code = _roomCode();
    final room = await client
        .from('vote_rooms')
        .insert({
          'title': roomSettings.title,
          'status': 'open',
          'room_code': code,
          'creator_id': user.id,
          'budget': roomSettings.budget,
          'max_distance_km': roomSettings.maxDistanceKm,
          'candidate_count': roomSettings.candidateCount ?? options.length,
          'allow_new_candidates': roomSettings.allowNewCandidates,
          'created_at': now.toIso8601String(),
          'expires_at': roomSettings.expiresAt(now).toIso8601String(),
        })
        .select('id,room_code')
        .single();
    final remoteId = room['id'].toString();
    await client.from('vote_room_members').insert({
      'room_id': remoteId,
      'user_id': user.id,
      'display_name': '创建者',
      'joined_at': DateTime.now().toIso8601String(),
    });
    final optionRows = await client
        .from('vote_options')
        .insert(
          options
              .map(
                (item) => {
                  'room_id': remoteId,
                  'target_type': item.targetType,
                  'target_id': item.targetId,
                  'title': item.title,
                  'price': item.price,
                  'distance_km': item.distanceKm,
                },
              )
              .toList(),
        )
        .select('id,target_id');
    final share = 'eatwise://vote/$code';
    return RemoteVoteRoom(
      remoteId: remoteId,
      roomCode: code,
      shareLink: share,
      optionIdsByTargetId: {
        for (final item in optionRows)
          item['target_id'].toString(): item['id'].toString(),
      },
    );
  }

  Future<void> endRemoteVoteRoom(String remoteRoomId) async {
    final client = await _client();
    if (client == null) return;
    await ensureAnonymousSession();
    await client
        .from('vote_rooms')
        .update({
          'status': 'closed',
          'ended_at': DateTime.now().toIso8601String(),
        })
        .eq('id', remoteRoomId);
  }

  Future<RemoteRoomSnapshot?> joinRemoteVoteRoom(String code) async {
    final client = await _client();
    if (client == null) return null;
    final user = await ensureAnonymousSession();
    if (user == null) return null;
    final joined = await client
        .rpc(
          'join_vote_room_by_code',
          params: {
            'p_room_code': code.trim().toUpperCase(),
            'p_display_name': '匿名成员',
          },
        )
        .maybeSingle();
    final roomId = joined?['room_id']?.toString();
    if (roomId == null) return null;
    final room = await client
        .from('vote_rooms')
        .select('id,title,room_code')
        .eq('id', roomId)
        .maybeSingle();
    if (room == null) return null;
    final options = await client
        .from('vote_options')
        .select('id,target_type,target_id,title,price,distance_km')
        .eq('room_id', room['id'].toString());
    return RemoteRoomSnapshot(
      remoteId: room['id'].toString(),
      roomCode: room['room_code'].toString(),
      title: room['title'].toString(),
      options: options.map((item) {
        return RemoteVoteOption(
          remoteOptionId: item['id'].toString(),
          candidate: RecommendationCandidate(
            id: item['target_id'].toString(),
            targetType: item['target_type'].toString(),
            title: item['title'].toString(),
            category: '云端候选',
            price: (item['price'] as num?)?.toInt(),
            distanceKm: (item['distance_km'] as num?)?.toDouble(),
          ),
        );
      }).toList(),
    );
  }

  Future<void> submitRemoteVote({
    required String remoteRoomId,
    required String remoteOptionId,
    required String voterName,
    required double score,
    required bool isRejected,
  }) async {
    final client = await _client();
    if (client == null) return;
    await ensureAnonymousSession();
    await client.from('vote_records').insert({
      'room_id': remoteRoomId,
      'option_id': remoteOptionId,
      'voter_name': voterName,
      'score': score,
      'is_rejected': isRejected,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Stream<List<Map<String, dynamic>>> watchRemoteRooms() async* {
    final client = await _client();
    if (client == null) {
      yield const [];
      return;
    }
    yield* client
        .from('vote_rooms')
        .stream(primaryKey: ['id'])
        .order('created_at')
        .map((rows) => rows);
  }

  Stream<List<RemoteVoteResult>> watchRemoteVoteResults(
    String remoteRoomId,
  ) async* {
    final client = await _client();
    if (client == null) {
      yield const [];
      return;
    }
    await ensureAnonymousSession();
    final optionRows = await client
        .from('vote_options')
        .select('id,title,price,distance_km')
        .eq('room_id', remoteRoomId);
    final options = {
      for (final item in optionRows) item['id'].toString(): item,
    };
    yield* client
        .from('vote_records')
        .stream(primaryKey: ['id'])
        .eq('room_id', remoteRoomId)
        .map((rows) => const RemoteVoteAggregator().aggregate(options, rows));
  }

  String _roomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = Random();
    return List.generate(6, (_) => chars[random.nextInt(chars.length)]).join();
  }

  Future<(int, int, int)> _syncCounts() async {
    final restaurants = await _db.select(_db.restaurants).get();
    final foods = await _db.select(_db.foodItems).get();
    final records = await _db.select(_db.mealRecords).get();
    return (restaurants.length, foods.length, records.length);
  }

  Future<void> _setCloudState(
    CloudConnectionState state, {
    String? userId,
    DateTime? syncedAt,
    String? error,
    AuthIdentityKind? identityKind,
    String? email,
  }) {
    return (_db.update(
      _db.userPreferences,
    )..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId))).write(
      UserPreferencesCompanion(
        cloudConnectionState: Value(state.name),
        cloudUserId: userId == null ? const Value.absent() : Value(userId),
        authIdentityKind: identityKind == null
            ? const Value.absent()
            : Value(identityKind.name),
        authEmail: email == null ? const Value.absent() : Value(email),
        lastSyncedAt: syncedAt == null ? const Value.absent() : Value(syncedAt),
        lastSyncError: error == null ? const Value(null) : Value(error),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> _mergeRemoteRestaurant(
    Map<String, dynamic> item,
    SyncConflictStrategy strategy,
  ) async {
    final id = item['id'].toString();
    final existing = await (_db.select(
      _db.restaurants,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    final remoteUpdatedAt = _parseDate(item['updated_at']);
    final remoteDeletedAt = _parseDate(item['deleted_at']);
    if (_localTombstoneWins(existing?.deletedAt, remoteDeletedAt)) return;
    if (await _recordConflictIfNeeded(
      objectType: 'restaurant',
      objectId: id,
      localUpdatedAt: existing?.updatedAt,
      remoteUpdatedAt: remoteUpdatedAt,
      localPayload: existing?.toJson(),
      remotePayload: item,
      strategy: strategy,
    )) {
      return;
    }
    if (!_shouldApplyRemote(
      existing?.updatedAt,
      remoteUpdatedAt,
      strategy,
      localDeletedAt: existing?.deletedAt,
      remoteDeletedAt: remoteDeletedAt,
    )) {
      return;
    }
    await _db
        .into(_db.restaurants)
        .insertOnConflictUpdate(
          RestaurantsCompanion.insert(
            id: id,
            ownerId: Value(item['owner_id']?.toString()),
            name: item['name']?.toString() ?? '',
            category: item['category']?.toString() ?? '其他',
            averagePrice: Value((item['average_price'] as num?)?.toInt()),
            address: Value(item['address']?.toString()),
            latitude: Value((item['latitude'] as num?)?.toDouble()),
            longitude: Value((item['longitude'] as num?)?.toDouble()),
            tagsJson: Value(item['tags_json']?.toString() ?? '[]'),
            supportedModesJson: Value(
              item['supported_modes_json']?.toString() ?? '[]',
            ),
            source: Value(item['source']?.toString()),
            sourcePoiId: Value(item['source_poi_id']?.toString()),
            sourceUpdatedAt: Value(_parseDate(item['source_updated_at'])),
            externalRating: Value(
              (item['external_rating'] as num?)?.toDouble(),
            ),
            openingHoursJson: Value(item['opening_hours_json']?.toString()),
            phone: Value(item['phone']?.toString()),
            imageUrl: Value(item['image_url']?.toString()),
            rawJson: Value(item['raw_json']?.toString()),
            meituanShopId: Value(item['meituan_shop_id']?.toString()),
            meituanDeepLink: Value(item['meituan_deep_link']?.toString()),
            meituanWebUrl: Value(item['meituan_web_url']?.toString()),
            meituanVerifiedAt: Value(_parseDate(item['meituan_verified_at'])),
            platformStatus: Value(
              item['platform_status']?.toString() ?? 'unknown',
            ),
            isBlocked: Value(item['is_blocked'] == true),
            isLowPriority: Value(item['is_low_priority'] == true),
            remoteId: Value(item['id']?.toString()),
            syncedAt: Value(DateTime.now()),
            deletedAt: Value(_parseDate(item['deleted_at'])),
            createdAt: _parseDate(item['created_at']) ?? DateTime.now(),
            updatedAt: _parseDate(item['updated_at']) ?? DateTime.now(),
          ),
        );
  }

  Future<void> _mergeRemoteFood(
    Map<String, dynamic> item,
    SyncConflictStrategy strategy,
  ) async {
    final id = item['id'].toString();
    final existing = await (_db.select(
      _db.foodItems,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    final remoteUpdatedAt = _parseDate(item['updated_at']);
    final remoteDeletedAt = _parseDate(item['deleted_at']);
    if (_localTombstoneWins(existing?.deletedAt, remoteDeletedAt)) return;
    if (await _recordConflictIfNeeded(
      objectType: 'food',
      objectId: id,
      localUpdatedAt: existing?.updatedAt,
      remoteUpdatedAt: remoteUpdatedAt,
      localPayload: existing?.toJson(),
      remotePayload: item,
      strategy: strategy,
    )) {
      return;
    }
    if (!_shouldApplyRemote(
      existing?.updatedAt,
      remoteUpdatedAt,
      strategy,
      localDeletedAt: existing?.deletedAt,
      remoteDeletedAt: remoteDeletedAt,
    )) {
      return;
    }
    await _db
        .into(_db.foodItems)
        .insertOnConflictUpdate(
          FoodItemsCompanion.insert(
            id: id,
            ownerId: Value(item['owner_id']?.toString()),
            restaurantId: Value(item['restaurant_id']?.toString()),
            name: item['name']?.toString() ?? '',
            price: (item['price'] as num?)?.toInt() ?? 0,
            tagsJson: Value(item['tags_json']?.toString() ?? '[]'),
            restrictionTagsJson: Value(
              item['restriction_tags_json']?.toString() ?? '[]',
            ),
            averageRating: Value(
              (item['average_rating'] as num?)?.toDouble() ?? 3.5,
            ),
            isBlocked: Value(item['is_blocked'] == true),
            isLowPriority: Value(item['is_low_priority'] == true),
            imageUrl: Value(item['image_url']?.toString()),
            remoteId: Value(item['id']?.toString()),
            syncedAt: Value(DateTime.now()),
            deletedAt: Value(_parseDate(item['deleted_at'])),
            createdAt: _parseDate(item['created_at']) ?? DateTime.now(),
            updatedAt: _parseDate(item['updated_at']) ?? DateTime.now(),
          ),
        );
  }

  Future<void> _mergeRemoteRecord(
    Map<String, dynamic> item,
    SyncConflictStrategy strategy,
  ) async {
    final id = item['id'].toString();
    final existing = await (_db.select(
      _db.mealRecords,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    final remoteUpdatedAt = _parseDate(item['updated_at']);
    final remoteDeletedAt = _parseDate(item['deleted_at']);
    if (_localTombstoneWins(existing?.deletedAt, remoteDeletedAt)) return;
    if (await _recordConflictIfNeeded(
      objectType: 'mealRecord',
      objectId: id,
      localUpdatedAt: existing?.updatedAt,
      remoteUpdatedAt: remoteUpdatedAt,
      localPayload: existing?.toJson(),
      remotePayload: item,
      strategy: strategy,
    )) {
      return;
    }
    if (!_shouldApplyRemote(
      existing?.updatedAt,
      remoteUpdatedAt,
      strategy,
      localDeletedAt: existing?.deletedAt,
      remoteDeletedAt: remoteDeletedAt,
    )) {
      return;
    }
    await _db
        .into(_db.mealRecords)
        .insertOnConflictUpdate(
          MealRecordsCompanion.insert(
            id: id,
            ownerId: Value(item['owner_id']?.toString()),
            restaurantId: Value(item['restaurant_id']?.toString()),
            foodItemId: Value(item['food_item_id']?.toString()),
            title: item['title']?.toString() ?? '',
            mealTime: _parseDate(item['meal_time']) ?? DateTime.now(),
            mealType: item['meal_type']?.toString() ?? '其他',
            actualCost: Value((item['actual_cost'] as num?)?.toInt()),
            rating: Value((item['rating'] as num?)?.toDouble()),
            mood: Value(item['mood']?.toString()),
            weather: Value(item['weather']?.toString()),
            note: Value(item['note']?.toString()),
            regret: Value(item['regret'] == true),
            willingAgain: Value(item['willing_again'] != false),
            priceFeeling: Value(item['price_feeling']?.toString()),
            tasteFeeling: Value(item['taste_feeling']?.toString()),
            remoteId: Value(item['id']?.toString()),
            syncedAt: Value(DateTime.now()),
            deletedAt: Value(_parseDate(item['deleted_at'])),
            createdAt: _parseDate(item['created_at']) ?? DateTime.now(),
            updatedAt: _parseDate(item['updated_at']) ?? DateTime.now(),
          ),
        );
  }

  bool _shouldApplyRemote(
    DateTime? localUpdatedAt,
    DateTime? remoteUpdatedAt,
    SyncConflictStrategy strategy, {
    DateTime? localDeletedAt,
    DateTime? remoteDeletedAt,
  }) {
    if (remoteDeletedAt != null &&
        (localDeletedAt == null || !localDeletedAt.isAfter(remoteDeletedAt))) {
      return true;
    }
    if (localDeletedAt != null &&
        (remoteDeletedAt == null || localDeletedAt.isAfter(remoteDeletedAt))) {
      return false;
    }
    if (strategy == SyncConflictStrategy.localWins) {
      return localUpdatedAt == null;
    }
    if (strategy == SyncConflictStrategy.remoteWins) return true;
    if (localUpdatedAt == null) return true;
    if (remoteUpdatedAt == null) return false;
    return remoteUpdatedAt.isAfter(localUpdatedAt);
  }

  bool _localTombstoneWins(
    DateTime? localDeletedAt,
    DateTime? remoteDeletedAt,
  ) {
    return localDeletedAt != null &&
        (remoteDeletedAt == null || localDeletedAt.isAfter(remoteDeletedAt));
  }

  Future<bool> _recordConflictIfNeeded({
    required String objectType,
    required String objectId,
    required DateTime? localUpdatedAt,
    required DateTime? remoteUpdatedAt,
    required Map<String, dynamic>? localPayload,
    required Map<String, dynamic> remotePayload,
    required SyncConflictStrategy strategy,
  }) async {
    if (strategy != SyncConflictStrategy.updatedAtWins) return false;
    if (localUpdatedAt == null ||
        remoteUpdatedAt == null ||
        localPayload == null) {
      return false;
    }
    final gap = localUpdatedAt.difference(remoteUpdatedAt).abs();
    if (gap > const Duration(minutes: 5)) return false;
    final comparableRemote = Map<String, dynamic>.from(remotePayload)
      ..remove('synced_at');
    final comparableLocal = Map<String, dynamic>.from(localPayload)
      ..remove('syncedAt');
    if (jsonEncode(comparableLocal) == jsonEncode(comparableRemote)) {
      return false;
    }
    await CloudConflictRepository(_db).record(
      objectType: objectType,
      objectId: objectId,
      localPayload: localPayload,
      remotePayload: remotePayload,
    );
    return true;
  }

  DateTime? _parseDate(Object? value) {
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  Map<String, dynamic> _restaurantPayload(RestaurantRow item, String ownerId) =>
      {
        'id': item.id,
        'owner_id': item.ownerId ?? ownerId,
        'name': item.name,
        'category': item.category,
        'average_price': item.averagePrice,
        'address': item.address,
        'latitude': item.latitude,
        'longitude': item.longitude,
        'tags_json': item.tagsJson,
        'supported_modes_json': item.supportedModesJson,
        'source': item.source,
        'source_poi_id': item.sourcePoiId,
        'source_updated_at': item.sourceUpdatedAt?.toIso8601String(),
        'external_rating': item.externalRating,
        'opening_hours_json': item.openingHoursJson,
        'phone': item.phone,
        'image_url': item.imageUrl,
        'raw_json': item.rawJson,
        'meituan_shop_id': item.meituanShopId,
        'meituan_deep_link': item.meituanDeepLink,
        'meituan_web_url': item.meituanWebUrl,
        'meituan_verified_at': item.meituanVerifiedAt?.toIso8601String(),
        'platform_status': item.platformStatus,
        'is_blocked': item.isBlocked,
        'is_low_priority': item.isLowPriority,
        'synced_at': DateTime.now().toIso8601String(),
        'deleted_at': item.deletedAt?.toIso8601String(),
        'created_at': item.createdAt.toIso8601String(),
        'updated_at': item.updatedAt.toIso8601String(),
      };

  Map<String, dynamic> _foodPayload(FoodItemRow item, String ownerId) => {
    'id': item.id,
    'owner_id': item.ownerId ?? ownerId,
    'restaurant_id': item.restaurantId,
    'name': item.name,
    'price': item.price,
    'tags_json': item.tagsJson,
    'restriction_tags_json': item.restrictionTagsJson,
    'average_rating': item.averageRating,
    'is_blocked': item.isBlocked,
    'is_low_priority': item.isLowPriority,
    'image_url': item.imageUrl,
    'synced_at': DateTime.now().toIso8601String(),
    'deleted_at': item.deletedAt?.toIso8601String(),
    'created_at': item.createdAt.toIso8601String(),
    'updated_at': item.updatedAt.toIso8601String(),
  };

  Map<String, dynamic> _recordPayload(MealRecordRow item, String ownerId) => {
    'id': item.id,
    'owner_id': item.ownerId ?? ownerId,
    'restaurant_id': item.restaurantId,
    'food_item_id': item.foodItemId,
    'title': item.title,
    'meal_time': item.mealTime.toIso8601String(),
    'meal_type': item.mealType,
    'actual_cost': item.actualCost,
    'rating': item.rating,
    'mood': item.mood,
    'weather': item.weather,
    'note': item.note,
    'regret': item.regret,
    'willing_again': item.willingAgain,
    'price_feeling': item.priceFeeling,
    'taste_feeling': item.tasteFeeling,
    'synced_at': DateTime.now().toIso8601String(),
    'deleted_at': item.deletedAt?.toIso8601String(),
    'created_at': item.createdAt.toIso8601String(),
    'updated_at': item.updatedAt.toIso8601String(),
  };
}
