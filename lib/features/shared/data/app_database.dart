import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

part 'app_database.g.dart';

@DataClassName('RestaurantRow')
class Restaurants extends Table {
  TextColumn get id => text()();
  TextColumn get ownerId => text().nullable()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  IntColumn get averagePrice => integer().nullable()();
  TextColumn get address => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get supportedModesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get source => text().nullable()();
  TextColumn get sourcePoiId => text().nullable()();
  DateTimeColumn get sourceUpdatedAt => dateTime().nullable()();
  RealColumn get externalRating => real().nullable()();
  TextColumn get openingHoursJson => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get rawJson => text().nullable()();
  TextColumn get meituanShopId => text().nullable()();
  TextColumn get meituanDeepLink => text().nullable()();
  TextColumn get meituanWebUrl => text().nullable()();
  DateTimeColumn get meituanVerifiedAt => dateTime().nullable()();
  TextColumn get platformStatus =>
      text().withDefault(const Constant('unknown'))();
  BoolColumn get isBlocked => boolean().withDefault(const Constant(false))();
  BoolColumn get isLowPriority =>
      boolean().withDefault(const Constant(false))();
  TextColumn get remoteId => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FoodItemRow')
class FoodItems extends Table {
  TextColumn get id => text()();
  TextColumn get ownerId => text().nullable()();
  TextColumn get restaurantId =>
      text().nullable().references(Restaurants, #id)();
  TextColumn get name => text()();
  IntColumn get price => integer()();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get restrictionTagsJson =>
      text().withDefault(const Constant('[]'))();
  RealColumn get averageRating => real().withDefault(const Constant(3.5))();
  BoolColumn get isBlocked => boolean().withDefault(const Constant(false))();
  BoolColumn get isLowPriority =>
      boolean().withDefault(const Constant(false))();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get remoteId => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MealRecordRow')
class MealRecords extends Table {
  TextColumn get id => text()();
  TextColumn get ownerId => text().nullable()();
  TextColumn get restaurantId =>
      text().nullable().references(Restaurants, #id)();
  TextColumn get foodItemId => text().nullable().references(FoodItems, #id)();
  TextColumn get title => text()();
  DateTimeColumn get mealTime => dateTime()();
  TextColumn get mealType => text()();
  IntColumn get actualCost => integer().nullable()();
  RealColumn get rating => real().nullable()();
  TextColumn get mood => text().nullable()();
  TextColumn get weather => text().nullable()();
  TextColumn get note => text().nullable()();
  BoolColumn get regret => boolean().withDefault(const Constant(false))();
  BoolColumn get willingAgain => boolean().withDefault(const Constant(true))();
  TextColumn get priceFeeling => text().nullable()();
  TextColumn get tasteFeeling => text().nullable()();
  TextColumn get remoteId => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('UserPreferenceRow')
class UserPreferences extends Table {
  TextColumn get id => text()();
  IntColumn get defaultBudget => integer().nullable()();
  RealColumn get defaultDistanceKm => real().nullable()();
  TextColumn get defaultMealMode => text().withDefault(const Constant('都可以'))();
  TextColumn get restrictionsJson => text().withDefault(const Constant('[]'))();
  TextColumn get tagWeightsJson => text().withDefault(const Constant('{}'))();
  TextColumn get customTagsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get aiEnabled => boolean().withDefault(const Constant(false))();
  BoolColumn get cloudSyncEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get supabaseUrl => text().nullable()();
  TextColumn get supabaseAnonKey => text().nullable()();
  TextColumn get syncScope => text().withDefault(const Constant('all'))();
  TextColumn get syncConflictStrategy =>
      text().withDefault(const Constant('updatedAtWins'))();
  TextColumn get cloudConnectionState =>
      text().withDefault(const Constant('notConfigured'))();
  TextColumn get cloudUserId => text().nullable()();
  TextColumn get localDeviceId => text().nullable()();
  TextColumn get authEmail => text().nullable()();
  TextColumn get authIdentityKind =>
      text().withDefault(const Constant('local'))();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();
  TextColumn get lastSyncError => text().nullable()();
  TextColumn get weatherApiKey => text().nullable()();
  RealColumn get lastLatitude => real().nullable()();
  RealColumn get lastLongitude => real().nullable()();
  TextColumn get lastWeather => text().nullable()();
  TextColumn get amapWebServiceKey => text().nullable()();
  TextColumn get recommendationProfile =>
      text().withDefault(const Constant('balanced'))();
  IntColumn get monthlyBudget => integer().nullable()();
  TextColumn get mapSource => text().withDefault(const Constant('amap'))();
  TextColumn get recentLocationsJson =>
      text().withDefault(const Constant('[]'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VoteRoomRow')
class VoteRooms extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get status => text().withDefault(const Constant('local'))();
  TextColumn get roomCode => text().nullable()();
  TextColumn get remoteId => text().nullable()();
  TextColumn get shareLink => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  IntColumn get budget => integer().nullable()();
  RealColumn get maxDistanceKm => real().nullable()();
  IntColumn get candidateCount => integer().nullable()();
  BoolColumn get allowNewCandidates =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get endedAt => dateTime().nullable()();
  BoolColumn get isCreator => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get expiresAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VoteOptionRow')
class VoteOptions extends Table {
  TextColumn get id => text()();
  TextColumn get roomId => text().references(VoteRooms, #id)();
  TextColumn get targetType => text()();
  TextColumn get targetId => text()();
  TextColumn get title => text()();
  IntColumn get price => integer().nullable()();
  RealColumn get distanceKm => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VoteRecordRow')
class VoteRecords extends Table {
  TextColumn get id => text()();
  TextColumn get roomId => text().references(VoteRooms, #id)();
  TextColumn get optionId => text().references(VoteOptions, #id)();
  TextColumn get voterName => text()();
  RealColumn get score => real()();
  BoolColumn get isRejected => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RecommendationRejectionRow')
class RecommendationRejections extends Table {
  TextColumn get id => text()();
  TextColumn get targetType => text()();
  TextColumn get targetId => text()();
  DateTimeColumn get rejectedAt => dateTime()();
  DateTimeColumn get expiresAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CloudSyncLogRow')
class CloudSyncLogs extends Table {
  TextColumn get id => text()();
  TextColumn get operation => text()();
  TextColumn get status => text()();
  TextColumn get scope => text().nullable()();
  TextColumn get objectType => text().nullable()();
  TextColumn get objectId => text().nullable()();
  TextColumn get errorType => text().nullable()();
  TextColumn get message => text()();
  TextColumn get conflictStrategy => text().nullable()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get finishedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CloudConflictRow')
class CloudConflicts extends Table {
  TextColumn get id => text()();
  TextColumn get objectType => text()();
  TextColumn get objectId => text()();
  TextColumn get fieldName => text().nullable()();
  TextColumn get localPayloadJson => text()();
  TextColumn get remotePayloadJson => text()();
  TextColumn get status => text().withDefault(const Constant('open'))();
  TextColumn get resolution => text().nullable()();
  DateTimeColumn get detectedAt => dateTime()();
  DateTimeColumn get resolvedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PreferenceSignalRow')
class PreferenceSignals extends Table {
  TextColumn get id => text()();
  TextColumn get targetType => text()();
  TextColumn get targetId => text().nullable()();
  TextColumn get tag => text().nullable()();
  RealColumn get delta => real()();
  TextColumn get reason => text()();
  TextColumn get mealRecordId =>
      text().nullable().references(MealRecords, #id)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Restaurants,
    FoodItems,
    MealRecords,
    UserPreferences,
    VoteRooms,
    VoteOptions,
    VoteRecords,
    RecommendationRejections,
    CloudSyncLogs,
    CloudConflicts,
    PreferenceSignals,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.executor);

  static const defaultPreferenceId = 'default';
  static const _uuid = Uuid();
  static String _encode(List<String> tags) => jsonEncode(tags);

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(restaurants, restaurants.isLowPriority);
        await m.addColumn(restaurants, restaurants.remoteId);
        await m.addColumn(restaurants, restaurants.syncedAt);
        await m.addColumn(foodItems, foodItems.isLowPriority);
        await m.addColumn(foodItems, foodItems.remoteId);
        await m.addColumn(foodItems, foodItems.syncedAt);
        await m.addColumn(mealRecords, mealRecords.remoteId);
        await m.addColumn(mealRecords, mealRecords.syncedAt);
        await m.addColumn(userPreferences, userPreferences.tagWeightsJson);
        await m.addColumn(userPreferences, userPreferences.supabaseUrl);
        await m.addColumn(userPreferences, userPreferences.supabaseAnonKey);
        await m.addColumn(userPreferences, userPreferences.weatherApiKey);
        await m.addColumn(userPreferences, userPreferences.lastLatitude);
        await m.addColumn(userPreferences, userPreferences.lastLongitude);
        await m.addColumn(userPreferences, userPreferences.lastWeather);
        await m.addColumn(voteRooms, voteRooms.roomCode);
        await m.addColumn(voteRooms, voteRooms.remoteId);
        await m.addColumn(voteRooms, voteRooms.shareLink);
        await m.addColumn(voteRooms, voteRooms.isSynced);
        await m.createTable(recommendationRejections);
      }
      if (from < 3) {
        await m.addColumn(restaurants, restaurants.ownerId);
        await m.addColumn(restaurants, restaurants.deletedAt);
        await m.addColumn(foodItems, foodItems.ownerId);
        await m.addColumn(foodItems, foodItems.deletedAt);
        await m.addColumn(mealRecords, mealRecords.ownerId);
        await m.addColumn(mealRecords, mealRecords.deletedAt);
        await m.addColumn(userPreferences, userPreferences.syncScope);
        await m.addColumn(
          userPreferences,
          userPreferences.syncConflictStrategy,
        );
        await m.addColumn(
          userPreferences,
          userPreferences.cloudConnectionState,
        );
        await m.addColumn(userPreferences, userPreferences.cloudUserId);
        await m.addColumn(userPreferences, userPreferences.lastSyncedAt);
        await m.addColumn(userPreferences, userPreferences.lastSyncError);
      }
      if (from < 4) {
        await m.addColumn(restaurants, restaurants.source);
        await m.addColumn(restaurants, restaurants.sourcePoiId);
        await m.addColumn(restaurants, restaurants.sourceUpdatedAt);
        await m.addColumn(restaurants, restaurants.externalRating);
        await m.addColumn(restaurants, restaurants.openingHoursJson);
        await m.addColumn(restaurants, restaurants.phone);
        await m.addColumn(restaurants, restaurants.rawJson);
      }
      if (from < 5) {
        await m.addColumn(restaurants, restaurants.meituanShopId);
        await m.addColumn(restaurants, restaurants.meituanDeepLink);
        await m.addColumn(restaurants, restaurants.meituanWebUrl);
        await m.addColumn(restaurants, restaurants.meituanVerifiedAt);
        await m.addColumn(restaurants, restaurants.platformStatus);
      }
      if (from < 6) {
        await m.addColumn(userPreferences, userPreferences.amapWebServiceKey);
      }
      if (from < 7) {
        await m.addColumn(
          userPreferences,
          userPreferences.recommendationProfile,
        );
      }
      if (from < 8) {
        await m.addColumn(userPreferences, userPreferences.monthlyBudget);
        await m.addColumn(restaurants, restaurants.imageUrl);
      }
      if (from < 9) {
        await m.addColumn(userPreferences, userPreferences.customTagsJson);
      }
      if (from < 10) {
        await m.addColumn(userPreferences, userPreferences.localDeviceId);
        await m.addColumn(userPreferences, userPreferences.authEmail);
        await m.addColumn(userPreferences, userPreferences.authIdentityKind);
        await m.addColumn(userPreferences, userPreferences.mapSource);
        await m.addColumn(userPreferences, userPreferences.recentLocationsJson);
        await m.addColumn(voteRooms, voteRooms.budget);
        await m.addColumn(voteRooms, voteRooms.maxDistanceKm);
        await m.addColumn(voteRooms, voteRooms.candidateCount);
        await m.addColumn(voteRooms, voteRooms.allowNewCandidates);
        await m.addColumn(voteRooms, voteRooms.endedAt);
        await m.addColumn(voteRooms, voteRooms.isCreator);
        await m.createTable(cloudSyncLogs);
        await m.createTable(preferenceSignals);
      }
      if (from < 11) {
        await m.addColumn(cloudSyncLogs, cloudSyncLogs.objectType);
        await m.addColumn(cloudSyncLogs, cloudSyncLogs.objectId);
        await m.addColumn(cloudSyncLogs, cloudSyncLogs.errorType);
        await m.addColumn(cloudSyncLogs, cloudSyncLogs.retryCount);
        await m.createTable(cloudConflicts);
      }
    },
  );

  Future<void> seedIfNeeded() async {
    final existing = await (select(restaurants)..limit(1)).getSingleOrNull();
    if (existing != null) {
      await _ensurePreference();
      return;
    }

    final now = DateTime.now();
    final noodle = _uuid.v4();
    final rice = _uuid.v4();
    final light = _uuid.v4();
    final hotpot = _uuid.v4();
    final home = _uuid.v4();

    await batch((batch) {
      batch.insertAll(restaurants, [
        RestaurantsCompanion.insert(
          id: noodle,
          name: '巷口牛肉面',
          category: '面食',
          averagePrice: const Value(26),
          address: const Value('附近 600 米'),
          latitude: const Value(31.231),
          longitude: const Value(121.475),
          tagsJson: Value(_encode(['热食', '面食', '牛肉', '午餐'])),
          supportedModesJson: Value(_encode(['堂食', '外卖', '打包'])),
          createdAt: now,
          updatedAt: now,
        ),
        RestaurantsCompanion.insert(
          id: rice,
          name: '阿姨盖浇饭',
          category: '米饭',
          averagePrice: const Value(22),
          address: const Value('楼下商圈'),
          latitude: const Value(31.234),
          longitude: const Value(121.478),
          tagsJson: Value(_encode(['米饭', '快餐', '饱腹', '便宜'])),
          supportedModesJson: Value(_encode(['堂食', '外卖'])),
          createdAt: now,
          updatedAt: now,
        ),
        RestaurantsCompanion.insert(
          id: light,
          name: '青禾轻食',
          category: '轻食',
          averagePrice: const Value(38),
          address: const Value('写字楼 B1'),
          latitude: const Value(31.238),
          longitude: const Value(121.481),
          tagsJson: Value(_encode(['清淡', '减脂', '高蛋白', '沙拉'])),
          supportedModesJson: Value(_encode(['堂食', '外卖'])),
          createdAt: now,
          updatedAt: now,
        ),
        RestaurantsCompanion.insert(
          id: hotpot,
          name: '小锅麻辣烫',
          category: '麻辣烫',
          averagePrice: const Value(32),
          address: const Value('美食街'),
          latitude: const Value(31.229),
          longitude: const Value(121.472),
          tagsJson: Value(_encode(['辣', '热食', '汤', '安慰食物'])),
          supportedModesJson: Value(_encode(['堂食', '外卖'])),
          createdAt: now,
          updatedAt: now,
        ),
        RestaurantsCompanion.insert(
          id: home,
          name: '自己做点简单的',
          category: '自做',
          averagePrice: const Value(18),
          address: const Value('家里'),
          tagsJson: Value(_encode(['自做', '省钱', '清淡', '健康'])),
          supportedModesJson: Value(_encode(['自做'])),
          createdAt: now,
          updatedAt: now,
        ),
      ]);

      batch.insertAll(foodItems, [
        _food('番茄牛腩面', noodle, 28, ['热食', '面食', '牛肉', '酸甜'], []),
        _food('红烧牛肉面', noodle, 26, ['热食', '面食', '牛肉'], ['不吃牛肉']),
        _food('青椒肉丝饭', rice, 24, ['米饭', '快餐', '饱腹'], []),
        _food('番茄鸡蛋饭', rice, 20, ['米饭', '便宜', '清淡'], []),
        _food('鸡胸肉能量碗', light, 36, ['减脂', '高蛋白', '清淡'], []),
        _food('经典麻辣烫', hotpot, 32, ['辣', '热食', '汤', '安慰食物'], ['不吃辣']),
        _food('蔬菜鸡蛋面', home, 16, ['自做', '热食', '省钱', '清淡'], []),
        _food('煎蛋三明治', home, 15, ['自做', '早餐', '快手'], []),
      ]);
    });

    await _ensurePreference();
  }

  Future<void> _ensurePreference() async {
    final pref = await (select(
      userPreferences,
    )..where((tbl) => tbl.id.equals(defaultPreferenceId))).getSingleOrNull();
    if (pref != null) return;
    await into(userPreferences).insert(
      UserPreferencesCompanion.insert(
        id: defaultPreferenceId,
        defaultBudget: const Value(50),
        defaultDistanceKm: const Value(3),
        defaultMealMode: const Value('都可以'),
        restrictionsJson: const Value('[]'),
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<String> exportJson() async {
    final payload = {
      'schemaVersion': schemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'restaurants': (await select(
        restaurants,
      ).get()).map((e) => e.toJson()).toList(),
      'foodItems': (await select(
        foodItems,
      ).get()).map((e) => e.toJson()).toList(),
      'mealRecords': (await select(
        mealRecords,
      ).get()).map((e) => e.toJson()).toList(),
      'preferences': (await select(
        userPreferences,
      ).get()).map((e) => e.toJson()).toList(),
      'voteRooms': (await select(
        voteRooms,
      ).get()).map((e) => e.toJson()).toList(),
      'voteOptions': (await select(
        voteOptions,
      ).get()).map((e) => e.toJson()).toList(),
      'voteRecords': (await select(
        voteRecords,
      ).get()).map((e) => e.toJson()).toList(),
      'cloudSyncLogs': (await select(
        cloudSyncLogs,
      ).get()).map((e) => e.toJson()).toList(),
      'cloudConflicts': (await select(
        cloudConflicts,
      ).get()).map((e) => e.toJson()).toList(),
      'preferenceSignals': (await select(
        preferenceSignals,
      ).get()).map((e) => e.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<JsonImportResult> importJsonBackup(String source) async {
    final parsed = jsonDecode(source);
    if (parsed is! Map<String, dynamic>) {
      throw const FormatException('备份文件必须是 JSON 对象。');
    }
    final restaurantsJson = _listFromBackup(parsed, 'restaurants');
    final foodsJson = _listFromBackup(parsed, 'foodItems');
    final recordsJson = _listFromBackup(parsed, 'mealRecords');
    final preferencesJson = _listFromBackup(parsed, 'preferences');
    final roomsJson = _listFromBackup(parsed, 'voteRooms');
    final optionsJson = _listFromBackup(parsed, 'voteOptions');
    final votesJson = _listFromBackup(parsed, 'voteRecords');
    final cloudLogsJson = _listFromBackup(parsed, 'cloudSyncLogs');
    final conflictsJson = _listFromBackup(parsed, 'cloudConflicts');
    final signalsJson = _listFromBackup(parsed, 'preferenceSignals');

    var imported = 0;
    await transaction(() async {
      for (final item in restaurantsJson) {
        final row = RestaurantRow.fromJson(_normalizeRestaurant(item));
        await _upsertByUpdatedAt(restaurants, row, row.toCompanion(false));
        imported++;
      }
      for (final item in foodsJson) {
        final row = FoodItemRow.fromJson(_normalizeFood(item));
        await _upsertByUpdatedAt(foodItems, row, row.toCompanion(false));
        imported++;
      }
      for (final item in recordsJson) {
        final row = MealRecordRow.fromJson(_normalizeRecord(item));
        await _upsertByUpdatedAt(mealRecords, row, row.toCompanion(false));
        imported++;
      }
      for (final item in preferencesJson) {
        await into(userPreferences).insertOnConflictUpdate(
          UserPreferenceRow.fromJson(
            _normalizePreference(item),
          ).toCompanion(false),
        );
        imported++;
      }
      for (final item in roomsJson) {
        await into(
          voteRooms,
        ).insertOnConflictUpdate(VoteRoomRow.fromJson(item).toCompanion(false));
        imported++;
      }
      for (final item in optionsJson) {
        await into(voteOptions).insertOnConflictUpdate(
          VoteOptionRow.fromJson(item).toCompanion(false),
        );
        imported++;
      }
      for (final item in votesJson) {
        await into(voteRecords).insertOnConflictUpdate(
          VoteRecordRow.fromJson(item).toCompanion(false),
        );
        imported++;
      }
      for (final item in cloudLogsJson) {
        await into(cloudSyncLogs).insertOnConflictUpdate(
          CloudSyncLogRow.fromJson(_normalizeCloudLog(item)).toCompanion(false),
        );
        imported++;
      }
      for (final item in conflictsJson) {
        await into(cloudConflicts).insertOnConflictUpdate(
          CloudConflictRow.fromJson(item).toCompanion(false),
        );
        imported++;
      }
      for (final item in signalsJson) {
        await into(preferenceSignals).insertOnConflictUpdate(
          PreferenceSignalRow.fromJson(item).toCompanion(false),
        );
        imported++;
      }
    });
    return JsonImportResult(importedRows: imported);
  }

  Future<void> clearUserData() async {
    await transaction(() async {
      await delete(voteRecords).go();
      await delete(preferenceSignals).go();
      await delete(cloudConflicts).go();
      await delete(cloudSyncLogs).go();
      await delete(voteOptions).go();
      await delete(voteRooms).go();
      await delete(recommendationRejections).go();
      await delete(mealRecords).go();
      await delete(foodItems).go();
      await delete(restaurants).go();
      await delete(userPreferences).go();
    });
    await seedIfNeeded();
  }

  Future<void> _upsertByUpdatedAt<T extends Table, D extends DataClass>(
    TableInfo<T, D> table,
    D row,
    Insertable<D> companion,
  ) async {
    final json = row.toJson();
    final id = json['id']?.toString();
    final updatedAt = _date(json['updatedAt']);
    if (id == null || updatedAt == null) {
      throw const FormatException('备份数据缺少 id 或 updatedAt。');
    }
    final existing = await (select(
      table,
    )..where((tbl) => table.$columns.first.equals(id))).getSingleOrNull();
    if (existing != null) {
      final existingUpdatedAt = _date(existing.toJson()['updatedAt']);
      if (existingUpdatedAt != null && existingUpdatedAt.isAfter(updatedAt)) {
        return;
      }
    }
    await into(table).insertOnConflictUpdate(companion);
  }

  static List<Map<String, dynamic>> _listFromBackup(
    Map<String, dynamic> payload,
    String key,
  ) {
    final value = payload[key] ?? const [];
    if (value is! List) {
      throw FormatException('$key 必须是数组。');
    }
    return value.map((item) {
      if (item is Map<String, dynamic>) return item;
      if (item is Map) {
        return item.map((key, value) => MapEntry(key.toString(), value));
      }
      throw FormatException('$key 中包含非对象项。');
    }).toList();
  }

  static Map<String, dynamic> _normalizeRestaurant(Map<String, dynamic> item) =>
      {
        'ownerId': null,
        'source': null,
        'sourcePoiId': null,
        'sourceUpdatedAt': null,
        'externalRating': null,
        'openingHoursJson': null,
        'phone': null,
        'imageUrl': null,
        'rawJson': null,
        'meituanShopId': null,
        'meituanDeepLink': null,
        'meituanWebUrl': null,
        'meituanVerifiedAt': null,
        'platformStatus': 'unknown',
        'deletedAt': null,
        ...item,
      };

  static Map<String, dynamic> _normalizeFood(Map<String, dynamic> item) => {
    'ownerId': null,
    'deletedAt': null,
    ...item,
  };

  static Map<String, dynamic> _normalizeRecord(Map<String, dynamic> item) => {
    'ownerId': null,
    'deletedAt': null,
    ...item,
  };

  static Map<String, dynamic> _normalizePreference(Map<String, dynamic> item) =>
      {
        'syncScope': 'all',
        'syncConflictStrategy': 'updatedAtWins',
        'cloudConnectionState': 'notConfigured',
        'cloudUserId': null,
        'lastSyncedAt': null,
        'lastSyncError': null,
        'amapWebServiceKey': null,
        'recommendationProfile': 'balanced',
        'monthlyBudget': null,
        'customTagsJson': '[]',
        'localDeviceId': null,
        'authEmail': null,
        'authIdentityKind': 'local',
        'mapSource': 'amap',
        'recentLocationsJson': '[]',
        ...item,
      };

  static Map<String, dynamic> _normalizeCloudLog(Map<String, dynamic> item) => {
    'objectType': null,
    'objectId': null,
    'errorType': null,
    'retryCount': 0,
    ...item,
  };

  static DateTime? _date(Object? value) {
    if (value is DateTime) return value;
    if (value is num) return DateTime.fromMillisecondsSinceEpoch(value.toInt());
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  static FoodItemsCompanion _food(
    String name,
    String restaurantId,
    int price,
    List<String> tags,
    List<String> restrictions,
  ) {
    final now = DateTime.now();
    return FoodItemsCompanion.insert(
      id: _uuid.v4(),
      restaurantId: Value(restaurantId),
      name: name,
      price: price,
      tagsJson: Value(_encode(tags)),
      restrictionTagsJson: Value(_encode(restrictions)),
      averageRating: const Value(3.8),
      createdAt: now,
      updatedAt: now,
    );
  }
}

class JsonImportResult {
  const JsonImportResult({required this.importedRows});

  final int importedRows;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'eatwise.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

String encodeTags(List<String> tags) => AppDatabase._encode(tags);

List<String> decodeTags(String json) {
  final value = jsonDecode(json);
  if (value is! List) return const [];
  return value.whereType<String>().toList();
}
