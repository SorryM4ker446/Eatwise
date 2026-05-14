import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/services/place_search_service.dart';
import '../../recommendation/domain/recommendation_models.dart';
import 'app_database.dart';

class CatalogRepository {
  CatalogRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<List<RestaurantRow>> watchRestaurants({bool includeBlocked = true}) {
    final query = _db.select(_db.restaurants)
      ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]);
    query.where((tbl) => tbl.deletedAt.isNull());
    if (!includeBlocked) {
      query.where((tbl) => tbl.isBlocked.equals(false));
    }
    return query.watch();
  }

  Stream<List<FoodItemRow>> watchFoodItems({bool includeBlocked = true}) {
    final query = _db.select(_db.foodItems)
      ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]);
    query.where((tbl) => tbl.deletedAt.isNull());
    if (!includeBlocked) {
      query.where((tbl) => tbl.isBlocked.equals(false));
    }
    return query.watch();
  }

  Future<List<RestaurantRow>> getRestaurants() {
    return (_db.select(
      _db.restaurants,
    )..where((tbl) => tbl.deletedAt.isNull())).get();
  }

  Future<List<FoodItemRow>> getFoodItems() {
    return (_db.select(
      _db.foodItems,
    )..where((tbl) => tbl.deletedAt.isNull())).get();
  }

  Future<void> addRestaurant({
    required String name,
    required String category,
    int? averagePrice,
    String? address,
    List<String> tags = const [],
    List<String> supportedModes = const ['堂食', '外卖'],
    bool isBlocked = false,
    bool isLowPriority = false,
    double? latitude,
    double? longitude,
    String? source,
    String? sourcePoiId,
    DateTime? sourceUpdatedAt,
    double? externalRating,
    String? openingHoursJson,
    String? phone,
    String? imageUrl,
    String? rawJson,
    String? meituanShopId,
    String? meituanDeepLink,
    String? meituanWebUrl,
    DateTime? meituanVerifiedAt,
    String platformStatus = 'unknown',
  }) async {
    final now = DateTime.now();
    await _db
        .into(_db.restaurants)
        .insert(
          RestaurantsCompanion.insert(
            id: _uuid.v4(),
            name: name.trim(),
            category: category.trim().isEmpty ? '其他' : category.trim(),
            averagePrice: Value(averagePrice),
            address: Value(address?.trim()),
            latitude: Value(latitude),
            longitude: Value(longitude),
            tagsJson: Value(encodeTags(tags)),
            supportedModesJson: Value(encodeTags(supportedModes)),
            source: Value(source),
            sourcePoiId: Value(sourcePoiId),
            sourceUpdatedAt: Value(sourceUpdatedAt),
            externalRating: Value(externalRating),
            openingHoursJson: Value(openingHoursJson),
            phone: Value(phone),
            imageUrl: Value(imageUrl),
            rawJson: Value(rawJson),
            meituanShopId: Value(meituanShopId),
            meituanDeepLink: Value(meituanDeepLink),
            meituanWebUrl: Value(meituanWebUrl),
            meituanVerifiedAt: Value(meituanVerifiedAt),
            platformStatus: Value(platformStatus),
            isBlocked: Value(isBlocked),
            isLowPriority: Value(isLowPriority),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateRestaurant({
    required String id,
    required String name,
    required String category,
    int? averagePrice,
    String? address,
    double? latitude,
    double? longitude,
    List<String> tags = const [],
    List<String> supportedModes = const ['堂食', '外卖'],
    bool isBlocked = false,
    bool isLowPriority = false,
    String? source,
    String? sourcePoiId,
    DateTime? sourceUpdatedAt,
    double? externalRating,
    String? openingHoursJson,
    String? phone,
    String? imageUrl,
    String? rawJson,
    String? meituanShopId,
    String? meituanDeepLink,
    String? meituanWebUrl,
    DateTime? meituanVerifiedAt,
    String platformStatus = 'unknown',
  }) async {
    await (_db.update(
      _db.restaurants,
    )..where((tbl) => tbl.id.equals(id))).write(
      RestaurantsCompanion(
        name: Value(name.trim()),
        category: Value(category.trim().isEmpty ? '其他' : category.trim()),
        averagePrice: Value(averagePrice),
        address: Value(address?.trim()),
        latitude: Value(latitude),
        longitude: Value(longitude),
        tagsJson: Value(encodeTags(tags)),
        supportedModesJson: Value(encodeTags(supportedModes)),
        source: Value(source),
        sourcePoiId: Value(sourcePoiId),
        sourceUpdatedAt: Value(sourceUpdatedAt),
        externalRating: Value(externalRating),
        openingHoursJson: Value(openingHoursJson),
        phone: Value(phone),
        imageUrl: Value(imageUrl),
        rawJson: Value(rawJson),
        meituanShopId: Value(meituanShopId),
        meituanDeepLink: Value(meituanDeepLink),
        meituanWebUrl: Value(meituanWebUrl),
        meituanVerifiedAt: Value(meituanVerifiedAt),
        platformStatus: Value(platformStatus),
        isBlocked: Value(isBlocked),
        isLowPriority: Value(isLowPriority),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> addFoodItem({
    String? restaurantId,
    required String name,
    required int price,
    List<String> tags = const [],
    List<String> restrictionTags = const [],
    bool isBlocked = false,
    bool isLowPriority = false,
    String? imageUrl,
  }) async {
    final now = DateTime.now();
    await _db
        .into(_db.foodItems)
        .insert(
          FoodItemsCompanion.insert(
            id: _uuid.v4(),
            restaurantId: Value(restaurantId),
            name: name.trim(),
            price: price,
            tagsJson: Value(encodeTags(tags)),
            restrictionTagsJson: Value(encodeTags(restrictionTags)),
            isBlocked: Value(isBlocked),
            isLowPriority: Value(isLowPriority),
            imageUrl: Value(
              imageUrl?.trim().isEmpty == true ? null : imageUrl?.trim(),
            ),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateFoodItem({
    required String id,
    String? restaurantId,
    required String name,
    required int price,
    List<String> tags = const [],
    List<String> restrictionTags = const [],
    bool isBlocked = false,
    bool isLowPriority = false,
    String? imageUrl,
  }) async {
    await (_db.update(_db.foodItems)..where((tbl) => tbl.id.equals(id))).write(
      FoodItemsCompanion(
        restaurantId: Value(restaurantId),
        name: Value(name.trim()),
        price: Value(price),
        tagsJson: Value(encodeTags(tags)),
        restrictionTagsJson: Value(encodeTags(restrictionTags)),
        isBlocked: Value(isBlocked),
        isLowPriority: Value(isLowPriority),
        imageUrl: Value(
          imageUrl?.trim().isEmpty == true ? null : imageUrl?.trim(),
        ),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updateRestaurantBlocked(String id, bool value) {
    return (_db.update(
      _db.restaurants,
    )..where((tbl) => tbl.id.equals(id))).write(
      RestaurantsCompanion(
        isBlocked: Value(value),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updateFoodBlocked(String id, bool value) {
    return (_db.update(_db.foodItems)..where((tbl) => tbl.id.equals(id))).write(
      FoodItemsCompanion(
        isBlocked: Value(value),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updateRestaurantLowPriority(String id, bool value) {
    return (_db.update(
      _db.restaurants,
    )..where((tbl) => tbl.id.equals(id))).write(
      RestaurantsCompanion(
        isLowPriority: Value(value),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updateFoodLowPriority(String id, bool value) {
    return (_db.update(_db.foodItems)..where((tbl) => tbl.id.equals(id))).write(
      FoodItemsCompanion(
        isLowPriority: Value(value),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteRestaurant(String id) async {
    await _db.transaction(() async {
      await (_db.update(_db.foodItems)
            ..where((tbl) => tbl.restaurantId.equals(id)))
          .write(const FoodItemsCompanion(restaurantId: Value(null)));
      await (_db.update(
        _db.restaurants,
      )..where((tbl) => tbl.id.equals(id))).write(
        RestaurantsCompanion(
          deletedAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<void> deleteFoodItem(String id) {
    return (_db.update(_db.foodItems)..where((tbl) => tbl.id.equals(id))).write(
      FoodItemsCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<RestaurantDuplicatePreview?> dedupePreview(
    NearbyRestaurant place,
  ) async {
    if (place.meituanShopId != null) {
      final existing =
          await (_db.select(_db.restaurants)..where(
                (tbl) =>
                    tbl.meituanShopId.equals(place.meituanShopId!) &
                    tbl.deletedAt.isNull(),
              ))
              .getSingleOrNull();
      if (existing != null) {
        return RestaurantDuplicatePreview(
          incoming: place,
          existing: existing,
          reason: '美团店铺 ID 相同',
        );
      }
    }
    if (place.sourcePoiId != null) {
      final existing =
          await (_db.select(_db.restaurants)..where(
                (tbl) =>
                    tbl.source.equals(place.source) &
                    tbl.sourcePoiId.equals(place.sourcePoiId!) &
                    tbl.deletedAt.isNull(),
              ))
              .getSingleOrNull();
      if (existing != null) {
        return RestaurantDuplicatePreview(
          incoming: place,
          existing: existing,
          reason: '地图 POI ID 相同',
        );
      }
    }
    final duplicate = await _findLikelyDuplicate(place);
    if (duplicate == null) return null;
    return RestaurantDuplicatePreview(
      incoming: place,
      existing: duplicate,
      reason: '名称和位置接近',
    );
  }

  Future<RestaurantBatchImportSummary> importNearbyRestaurants(
    List<NearbyRestaurant> places, {
    List<String> tags = const [],
    DuplicateImportAction duplicateAction = DuplicateImportAction.skip,
  }) async {
    var created = 0;
    var updated = 0;
    var skipped = 0;
    for (final place in places) {
      final result = await importNearbyRestaurant(
        place,
        extraTags: tags,
        duplicateAction: duplicateAction,
      );
      switch (result.status) {
        case RestaurantImportStatus.created:
          created++;
        case RestaurantImportStatus.updated:
          updated++;
        case RestaurantImportStatus.duplicate:
          skipped++;
      }
    }
    return RestaurantBatchImportSummary(
      created: created,
      updated: updated,
      skipped: skipped,
    );
  }

  Future<RestaurantImportResult> importNearbyRestaurant(
    NearbyRestaurant place, {
    List<String> extraTags = const [],
    DuplicateImportAction duplicateAction = DuplicateImportAction.skip,
  }) async {
    final now = DateTime.now();
    final platformStatus = _platformStatusFor(place);
    final tags = {..._suggestTags(place), ...extraTags}.toList();
    if (place.meituanShopId != null) {
      final existing =
          await (_db.select(_db.restaurants)..where(
                (tbl) =>
                    tbl.meituanShopId.equals(place.meituanShopId!) &
                    tbl.deletedAt.isNull(),
              ))
              .getSingleOrNull();
      if (existing != null) {
        await _updateImportedRestaurant(existing, place, now, platformStatus);
        return RestaurantImportResult.updated(existing);
      }
    }
    if (place.sourcePoiId != null) {
      final existing =
          await (_db.select(_db.restaurants)..where(
                (tbl) =>
                    tbl.source.equals(place.source) &
                    tbl.sourcePoiId.equals(place.sourcePoiId!) &
                    tbl.deletedAt.isNull(),
              ))
              .getSingleOrNull();
      if (existing != null) {
        await _updateImportedRestaurant(existing, place, now, platformStatus);
        return RestaurantImportResult.updated(existing);
      }
    }

    final duplicate = await _findLikelyDuplicate(place);
    if (duplicate != null) {
      if (duplicateAction == DuplicateImportAction.updateExisting) {
        await _updateImportedRestaurant(duplicate, place, now, platformStatus);
        return RestaurantImportResult.updated(duplicate);
      }
      if (duplicateAction == DuplicateImportAction.createAnyway) {
        await _createImportedRestaurant(place, now, platformStatus, tags);
        return const RestaurantImportResult.created();
      }
      return RestaurantImportResult.duplicate(duplicate);
    }

    await _createImportedRestaurant(place, now, platformStatus, tags);
    return const RestaurantImportResult.created();
  }

  Future<void> _createImportedRestaurant(
    NearbyRestaurant place,
    DateTime now,
    String platformStatus,
    List<String> tags,
  ) {
    return addRestaurant(
      name: place.name,
      category: _categoryFromPlace(place),
      averagePrice: place.averagePrice,
      address: place.address,
      latitude: place.latitude,
      longitude: place.longitude,
      tags: tags,
      supportedModes: const ['堂食'],
      source: place.source,
      sourcePoiId: place.sourcePoiId,
      sourceUpdatedAt: now,
      externalRating: place.rating,
      openingHoursJson: place.openingHours == null
          ? null
          : jsonEncode({'text': place.openingHours}),
      phone: place.phone,
      imageUrl: place.imageUrl,
      rawJson: place.rawJsonString,
      meituanShopId: place.meituanShopId,
      meituanDeepLink: place.meituanDeepLink,
      meituanWebUrl: place.meituanWebUrl,
      meituanVerifiedAt: place.meituanVerifiedAt,
      platformStatus: platformStatus,
    );
  }

  Future<void> _updateImportedRestaurant(
    RestaurantRow existing,
    NearbyRestaurant place,
    DateTime now,
    String platformStatus,
  ) {
    return updateRestaurant(
      id: existing.id,
      name: place.name,
      category: _categoryFromPlace(place),
      averagePrice: place.averagePrice ?? existing.averagePrice,
      address: place.address,
      latitude: place.latitude,
      longitude: place.longitude,
      tags: _suggestTags(place),
      supportedModes: decodeTags(existing.supportedModesJson).isEmpty
          ? const ['堂食']
          : decodeTags(existing.supportedModesJson),
      source: place.source,
      sourcePoiId: place.sourcePoiId,
      sourceUpdatedAt: now,
      externalRating: place.rating,
      openingHoursJson: place.openingHours == null
          ? null
          : jsonEncode({'text': place.openingHours}),
      phone: place.phone,
      imageUrl: place.imageUrl ?? existing.imageUrl,
      rawJson: place.rawJsonString,
      meituanShopId: place.meituanShopId ?? existing.meituanShopId,
      meituanDeepLink: place.meituanDeepLink ?? existing.meituanDeepLink,
      meituanWebUrl: place.meituanWebUrl ?? existing.meituanWebUrl,
      meituanVerifiedAt: place.meituanVerifiedAt ?? existing.meituanVerifiedAt,
      platformStatus: _strongerPlatformStatus(
        existing.platformStatus,
        platformStatus,
      ),
    );
  }

  Future<RestaurantRow?> _findLikelyDuplicate(NearbyRestaurant place) async {
    final restaurants = await getRestaurants();
    for (final item in restaurants) {
      if (!_similarName(item.name, place.name)) continue;
      if (item.latitude == null || item.longitude == null) return item;
      final latDiff = (item.latitude! - place.latitude).abs();
      final lngDiff = (item.longitude! - place.longitude).abs();
      if (latDiff < 0.0008 && lngDiff < 0.0008) return item;
    }
    return null;
  }

  bool _similarName(String a, String b) {
    final left = a.replaceAll(RegExp(r'\s+'), '').toLowerCase();
    final right = b.replaceAll(RegExp(r'\s+'), '').toLowerCase();
    if (left == right) return true;
    return left.length >= 3 &&
        right.length >= 3 &&
        (left.contains(right) || right.contains(left));
  }

  String _platformStatusFor(NearbyRestaurant place) {
    if (place.platformStatus != MerchantPlatformStatus.unknown) {
      return place.platformStatus.name;
    }
    if (place.meituanShopId != null ||
        place.meituanDeepLink != null ||
        place.meituanWebUrl != null) {
      return MerchantPlatformStatus.meituanLinked.name;
    }
    return MerchantPlatformStatus.unknown.name;
  }

  String _strongerPlatformStatus(String existing, String incoming) {
    int rank(String value) => switch (value) {
      'meituanVerified' => 2,
      'meituanLinked' => 1,
      _ => 0,
    };
    return rank(incoming) > rank(existing) ? incoming : existing;
  }

  String _categoryFromPlace(NearbyRestaurant place) {
    final category = place.category?.trim();
    if (category == null || category.isEmpty) return '地图导入';
    if (category.contains('restaurant') || category.contains('food')) {
      return '餐厅';
    }
    if (category.contains('cafe')) return '咖啡';
    if (category.contains('fast_food')) return '快餐';
    return category;
  }

  List<String> _suggestTags(NearbyRestaurant place) {
    final tags = <String>{'堂食'};
    final text = '${place.name} ${place.category ?? ''} ${place.address}'
        .toLowerCase();
    if (text.contains('fast') || text.contains('快餐')) tags.add('快餐');
    if (text.contains('noodle') || text.contains('面')) tags.add('面食');
    if (text.contains('rice') || text.contains('饭')) tags.add('米饭');
    if (text.contains('cafe') ||
        text.contains('coffee') ||
        text.contains('咖啡')) {
      tags.add('饮品');
    }
    if (text.contains('hotpot') || text.contains('麻辣') || text.contains('火锅')) {
      tags.add('辣');
    }
    return tags.toList();
  }

  Future<RejectionRecordResult> recordRejection({
    required String targetType,
    required String targetId,
    Duration duration = const Duration(hours: 12),
  }) async {
    final now = DateTime.now();
    final activeCount =
        await (_db.select(_db.recommendationRejections)..where(
              (tbl) =>
                  tbl.targetType.equals(targetType) &
                  tbl.targetId.equals(targetId) &
                  tbl.expiresAt.isBiggerThanValue(now),
            ))
            .get()
            .then((items) => items.length + 1);
    await _db
        .into(_db.recommendationRejections)
        .insert(
          RecommendationRejectionsCompanion.insert(
            id: _uuid.v4(),
            targetType: targetType,
            targetId: targetId,
            rejectedAt: now,
            expiresAt: now.add(duration),
          ),
        );
    final promoted = activeCount >= 3;
    if (promoted) {
      if (targetType == 'food') {
        await updateFoodLowPriority(targetId, true);
      } else if (targetType == 'restaurant') {
        await updateRestaurantLowPriority(targetId, true);
      }
    }
    return RejectionRecordResult(
      activeCount: activeCount,
      promotedToLowPriority: promoted,
    );
  }
}

class RejectionRecordResult {
  const RejectionRecordResult({
    required this.activeCount,
    required this.promotedToLowPriority,
  });

  final int activeCount;
  final bool promotedToLowPriority;
}

class RestaurantImportResult {
  const RestaurantImportResult._(this.status, {this.duplicate});

  const RestaurantImportResult.created()
    : this._(RestaurantImportStatus.created);
  const RestaurantImportResult.updated(RestaurantRow row)
    : this._(RestaurantImportStatus.updated, duplicate: row);
  const RestaurantImportResult.duplicate(RestaurantRow row)
    : this._(RestaurantImportStatus.duplicate, duplicate: row);

  final RestaurantImportStatus status;
  final RestaurantRow? duplicate;
}

enum RestaurantImportStatus { created, updated, duplicate }

enum DuplicateImportAction { skip, updateExisting, createAnyway }

class RestaurantDuplicatePreview {
  const RestaurantDuplicatePreview({
    required this.incoming,
    required this.existing,
    required this.reason,
  });

  final NearbyRestaurant incoming;
  final RestaurantRow existing;
  final String reason;
}

class RestaurantBatchImportSummary {
  const RestaurantBatchImportSummary({
    required this.created,
    required this.updated,
    required this.skipped,
  });

  final int created;
  final int updated;
  final int skipped;
  int get total => created + updated + skipped;
}

class MealRecordRepository {
  MealRecordRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<List<MealRecordRow>> watchRecords() {
    return (_db.select(_db.mealRecords)
          ..where((tbl) => tbl.deletedAt.isNull())
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.mealTime)]))
        .watch();
  }

  Future<List<MealRecordRow>> getRecords() {
    return (_db.select(
      _db.mealRecords,
    )..where((tbl) => tbl.deletedAt.isNull())).get();
  }

  Future<String> createFromRecommendation({
    required RecommendationResult result,
    required RecommendationInput input,
  }) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    await _db
        .into(_db.mealRecords)
        .insert(
          MealRecordsCompanion.insert(
            id: id,
            restaurantId: Value(result.candidate.restaurantId),
            foodItemId: Value(result.candidate.foodItemId),
            title: result.candidate.title,
            mealTime: now,
            mealType: mealTypeFor(now),
            actualCost: Value(result.candidate.price),
            mood: Value(input.mood),
            weather: Value(input.weather),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<String> createManual({
    required String title,
    int? actualCost,
    DateTime? mealTime,
    String? mealType,
    double? rating,
    String? mood,
    String? weather,
    String? note,
    bool regret = false,
    bool willingAgain = true,
  }) async {
    final now = DateTime.now();
    final time = mealTime ?? now;
    final id = _uuid.v4();
    await _db
        .into(_db.mealRecords)
        .insert(
          MealRecordsCompanion.insert(
            id: id,
            title: title,
            mealTime: time,
            mealType: mealType ?? mealTypeFor(time),
            actualCost: Value(actualCost),
            rating: Value(rating),
            mood: Value(mood),
            weather: Value(weather),
            note: Value(note),
            regret: Value(regret),
            willingAgain: Value(willingAgain),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> updateFeedback({
    required String recordId,
    required double rating,
    required bool regret,
    required bool willingAgain,
    int? actualCost,
    String? priceFeeling,
    String? tasteFeeling,
    String? note,
  }) async {
    await (_db.update(
      _db.mealRecords,
    )..where((tbl) => tbl.id.equals(recordId))).write(
      MealRecordsCompanion(
        rating: Value(rating),
        regret: Value(regret),
        willingAgain: Value(willingAgain),
        actualCost: Value(actualCost),
        priceFeeling: Value(priceFeeling),
        tasteFeeling: Value(tasteFeeling),
        note: Value(note),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}

class PreferenceRepository {
  PreferenceRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<UserPreferenceRow> watch() {
    return (_db.select(_db.userPreferences)
          ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
        .watchSingle();
  }

  Future<UserPreferenceRow> get() async {
    await _db.seedIfNeeded();
    return (_db.select(_db.userPreferences)
          ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
        .getSingle();
  }

  Future<void> save({
    int? defaultBudget,
    double? defaultDistanceKm,
    String? defaultMealMode,
    List<String>? restrictions,
    Map<String, double>? tagWeights,
    bool? aiEnabled,
    bool? cloudSyncEnabled,
    String? supabaseUrl,
    String? supabaseAnonKey,
    String? syncScope,
    String? syncConflictStrategy,
    String? cloudConnectionState,
    String? cloudUserId,
    DateTime? lastSyncedAt,
    String? lastSyncError,
    String? weatherApiKey,
    double? lastLatitude,
    double? lastLongitude,
    String? lastWeather,
    String? amapWebServiceKey,
    String? recommendationProfile,
    int? monthlyBudget,
    List<String>? customTags,
    String? localDeviceId,
    String? authEmail,
    String? authIdentityKind,
    String? mapSource,
    List<String>? recentLocations,
  }) {
    return (_db.update(
      _db.userPreferences,
    )..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId))).write(
      UserPreferencesCompanion(
        defaultBudget: defaultBudget == null
            ? const Value.absent()
            : Value(defaultBudget),
        defaultDistanceKm: defaultDistanceKm == null
            ? const Value.absent()
            : Value(defaultDistanceKm),
        defaultMealMode: defaultMealMode == null
            ? const Value.absent()
            : Value(defaultMealMode),
        restrictionsJson: restrictions == null
            ? const Value.absent()
            : Value(encodeTags(restrictions)),
        tagWeightsJson: tagWeights == null
            ? const Value.absent()
            : Value(encodeMap(tagWeights)),
        aiEnabled: aiEnabled == null ? const Value.absent() : Value(aiEnabled),
        cloudSyncEnabled: cloudSyncEnabled == null
            ? const Value.absent()
            : Value(cloudSyncEnabled),
        supabaseUrl: supabaseUrl == null
            ? const Value.absent()
            : Value(supabaseUrl),
        supabaseAnonKey: supabaseAnonKey == null
            ? const Value.absent()
            : Value(supabaseAnonKey),
        syncScope: syncScope == null ? const Value.absent() : Value(syncScope),
        syncConflictStrategy: syncConflictStrategy == null
            ? const Value.absent()
            : Value(syncConflictStrategy),
        cloudConnectionState: cloudConnectionState == null
            ? const Value.absent()
            : Value(cloudConnectionState),
        cloudUserId: cloudUserId == null
            ? const Value.absent()
            : Value(cloudUserId),
        localDeviceId: localDeviceId == null
            ? const Value.absent()
            : Value(localDeviceId),
        authEmail: authEmail == null ? const Value.absent() : Value(authEmail),
        authIdentityKind: authIdentityKind == null
            ? const Value.absent()
            : Value(authIdentityKind),
        lastSyncedAt: lastSyncedAt == null
            ? const Value.absent()
            : Value(lastSyncedAt),
        lastSyncError: lastSyncError == null
            ? const Value.absent()
            : Value(lastSyncError),
        weatherApiKey: weatherApiKey == null
            ? const Value.absent()
            : Value(weatherApiKey),
        lastLatitude: lastLatitude == null
            ? const Value.absent()
            : Value(lastLatitude),
        lastLongitude: lastLongitude == null
            ? const Value.absent()
            : Value(lastLongitude),
        lastWeather: lastWeather == null
            ? const Value.absent()
            : Value(lastWeather),
        amapWebServiceKey: amapWebServiceKey == null
            ? const Value.absent()
            : Value(amapWebServiceKey),
        recommendationProfile: recommendationProfile == null
            ? const Value.absent()
            : Value(recommendationProfile),
        monthlyBudget: monthlyBudget == null
            ? const Value.absent()
            : Value(monthlyBudget),
        customTagsJson: customTags == null
            ? const Value.absent()
            : Value(encodeTags(_normalizeCustomTags(customTags))),
        mapSource: mapSource == null ? const Value.absent() : Value(mapSource),
        recentLocationsJson: recentLocations == null
            ? const Value.absent()
            : Value(encodeTags(recentLocations)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  List<RecentLocation> decodeRecentLocations(UserPreferenceRow pref) {
    final parsed = jsonDecodeSafe(pref.recentLocationsJson);
    if (parsed is! List) return const [];
    return parsed
        .whereType<Map>()
        .map((item) {
          final map = item.map((key, value) => MapEntry(key.toString(), value));
          return RecentLocation.fromJson(map);
        })
        .whereType<RecentLocation>()
        .toList();
  }

  Future<void> addRecentLocation(RecentLocation location) async {
    final pref = await get();
    final current = decodeRecentLocations(
      pref,
    ).where((item) => item.id != location.id).toList();
    final next = [
      location.copyWith(lastUsedAt: DateTime.now()),
      ...current,
    ].take(8).toList();
    await _saveRecentLocations(next);
  }

  Future<void> renameRecentLocation(String id, String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final pref = await get();
    final next = decodeRecentLocations(pref)
        .map((item) => item.id == id ? item.copyWith(name: trimmed) : item)
        .toList();
    await _saveRecentLocations(next);
  }

  Future<void> deleteRecentLocation(String id) async {
    final pref = await get();
    final next = decodeRecentLocations(
      pref,
    ).where((item) => item.id != id).toList();
    await _saveRecentLocations(next);
  }

  Future<void> _saveRecentLocations(List<RecentLocation> locations) {
    final encoded = jsonEncode(locations.map((item) => item.toJson()).toList());
    return (_db.update(
      _db.userPreferences,
    )..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId))).write(
      UserPreferencesCompanion(
        recentLocationsJson: Value(encoded),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> addCustomTag(String tag) async {
    final trimmed = tag.trim();
    if (trimmed.isEmpty) return;
    final pref = await get();
    final tags = decodeTags(pref.customTagsJson).toSet()..add(trimmed);
    await save(customTags: tags.toList()..sort());
  }

  Future<void> renameCustomTag(String oldTag, String newTag) async {
    final from = oldTag.trim();
    final to = newTag.trim();
    if (from.isEmpty || to.isEmpty) return;
    final pref = await get();
    final tags = decodeTags(pref.customTagsJson).toSet();
    if (!tags.remove(from)) return;
    tags.add(to);
    await save(customTags: tags.toList()..sort());
  }

  Future<void> deleteCustomTag(String tag) async {
    final pref = await get();
    final tags = decodeTags(pref.customTagsJson).toSet()..remove(tag.trim());
    await save(customTags: tags.toList()..sort());
  }

  Future<void> updateTagWeightsFromFeedback({
    required List<String> tags,
    required double rating,
    required bool regret,
    String? mealRecordId,
    String? restaurantId,
    String? foodItemId,
  }) async {
    final pref = await get();
    final weights = decodeMap(pref.tagWeightsJson);
    final delta = regret ? -0.18 : (rating - 3) * 0.08;
    for (final tag in tags) {
      final next = (weights[tag] ?? 0) + delta;
      weights[tag] = next.clamp(-0.6, 0.8);
    }
    final now = DateTime.now();
    await _db.batch((batch) {
      for (final tag in tags) {
        batch.insert(
          _db.preferenceSignals,
          PreferenceSignalsCompanion.insert(
            id: _uuid.v4(),
            targetType: 'tag',
            targetId: const Value(null),
            tag: Value(tag),
            delta: delta,
            reason: regret ? 'regret' : 'rating',
            mealRecordId: Value(mealRecordId),
            createdAt: now,
          ),
        );
      }
      if (restaurantId != null) {
        batch.insert(
          _db.preferenceSignals,
          PreferenceSignalsCompanion.insert(
            id: _uuid.v4(),
            targetType: 'restaurant',
            targetId: Value(restaurantId),
            delta: delta,
            reason: regret ? 'regret' : 'rating',
            mealRecordId: Value(mealRecordId),
            createdAt: now,
          ),
        );
      }
      if (foodItemId != null) {
        batch.insert(
          _db.preferenceSignals,
          PreferenceSignalsCompanion.insert(
            id: _uuid.v4(),
            targetType: 'food',
            targetId: Value(foodItemId),
            delta: delta,
            reason: regret ? 'regret' : 'rating',
            mealRecordId: Value(mealRecordId),
            createdAt: now,
          ),
        );
      }
    });
    await save(tagWeights: weights);
  }

  List<String> _normalizeCustomTags(List<String> tags) {
    final seen = <String>{};
    for (final tag in tags) {
      final trimmed = tag.trim();
      if (trimmed.isNotEmpty) seen.add(trimmed);
    }
    return seen.toList()..sort();
  }
}

class VoteRepository {
  VoteRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Future<void> saveLocalRoom({
    required String title,
    required List<VoteOptionDraft> options,
    required List<VoteDraft> votes,
    String? roomCode,
    String? shareLink,
    bool isSynced = false,
    String? remoteId,
    int? budget,
    double? maxDistanceKm,
    int? candidateCount,
    bool allowNewCandidates = false,
    DateTime? expiresAt,
    DateTime? endedAt,
    bool isCreator = false,
  }) async {
    final now = DateTime.now();
    final roomId = _uuid.v4();
    await _db.transaction(() async {
      await _db
          .into(_db.voteRooms)
          .insert(
            VoteRoomsCompanion.insert(
              id: roomId,
              title: title,
              roomCode: Value(roomCode),
              shareLink: Value(shareLink),
              isSynced: Value(isSynced),
              remoteId: Value(remoteId),
              budget: Value(budget),
              maxDistanceKm: Value(maxDistanceKm),
              candidateCount: Value(candidateCount),
              allowNewCandidates: Value(allowNewCandidates),
              endedAt: Value(endedAt),
              isCreator: Value(isCreator),
              createdAt: now,
              expiresAt: Value(expiresAt),
            ),
          );
      final optionIds = <String, String>{};
      for (final option in options) {
        final id = _uuid.v4();
        optionIds[option.targetId] = id;
        await _db
            .into(_db.voteOptions)
            .insert(
              VoteOptionsCompanion.insert(
                id: id,
                roomId: roomId,
                targetType: option.targetType,
                targetId: option.targetId,
                title: option.title,
                price: Value(option.price),
                distanceKm: Value(option.distanceKm),
              ),
            );
      }
      for (final vote in votes) {
        final optionId = optionIds[vote.optionTargetId];
        if (optionId == null) continue;
        await _db
            .into(_db.voteRecords)
            .insert(
              VoteRecordsCompanion.insert(
                id: _uuid.v4(),
                roomId: roomId,
                optionId: optionId,
                voterName: vote.voterName,
                score: vote.score,
                isRejected: Value(vote.isRejected),
                createdAt: now,
              ),
            );
      }
    });
  }

  Stream<List<VoteRoomRow>> watchRooms() {
    return (_db.select(
      _db.voteRooms,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)])).watch();
  }
}

class CloudSyncLogRepository {
  CloudSyncLogRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<List<CloudSyncLogRow>> watchRecent({int limit = 20}) {
    return (_db.select(_db.cloudSyncLogs)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)])
          ..limit(limit))
        .watch();
  }

  Future<List<CloudSyncLogRow>> getFailed({int limit = 10}) {
    return (_db.select(_db.cloudSyncLogs)
          ..where((tbl) => tbl.status.equals('failed'))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)])
          ..limit(limit))
        .get();
  }

  Future<String> start({
    required String operation,
    String? scope,
    String? conflictStrategy,
    String? objectType,
    String? objectId,
    String? errorType,
    int retryCount = 0,
    String message = '开始同步',
  }) async {
    final id = _uuid.v4();
    await _db
        .into(_db.cloudSyncLogs)
        .insert(
          CloudSyncLogsCompanion.insert(
            id: id,
            operation: operation,
            status: 'running',
            scope: Value(scope),
            objectType: Value(objectType),
            objectId: Value(objectId),
            errorType: Value(errorType),
            message: message,
            conflictStrategy: Value(conflictStrategy),
            retryCount: Value(retryCount),
            startedAt: DateTime.now(),
          ),
        );
    return id;
  }

  Future<void> finish(
    String id, {
    required bool success,
    required String message,
    String? errorType,
  }) {
    return (_db.update(
      _db.cloudSyncLogs,
    )..where((tbl) => tbl.id.equals(id))).write(
      CloudSyncLogsCompanion(
        status: Value(success ? 'success' : 'failed'),
        message: Value(message),
        errorType: errorType == null ? const Value.absent() : Value(errorType),
        finishedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> incrementRetry(String id) {
    return _db.customStatement(
      'update cloud_sync_logs set retry_count = retry_count + 1 where id = ?',
      [id],
    );
  }
}

class CloudConflictRepository {
  CloudConflictRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<List<CloudConflictRow>> watchOpen() {
    return (_db.select(_db.cloudConflicts)
          ..where((tbl) => tbl.status.equals('open'))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.detectedAt)]))
        .watch();
  }

  Future<List<CloudConflictRow>> getOpen() {
    return (_db.select(
      _db.cloudConflicts,
    )..where((tbl) => tbl.status.equals('open'))).get();
  }

  Future<String> record({
    required String objectType,
    required String objectId,
    String? fieldName,
    required Map<String, dynamic> localPayload,
    required Map<String, dynamic> remotePayload,
  }) async {
    final existing =
        await (_db.select(_db.cloudConflicts)..where(
              (tbl) =>
                  tbl.objectType.equals(objectType) &
                  tbl.objectId.equals(objectId) &
                  tbl.status.equals('open'),
            ))
            .getSingleOrNull();
    if (existing != null) return existing.id;
    final id = _uuid.v4();
    await _db
        .into(_db.cloudConflicts)
        .insert(
          CloudConflictsCompanion.insert(
            id: id,
            objectType: objectType,
            objectId: objectId,
            fieldName: Value(fieldName),
            localPayloadJson: jsonEncode(localPayload),
            remotePayloadJson: jsonEncode(remotePayload),
            detectedAt: DateTime.now(),
          ),
        );
    return id;
  }

  Future<void> resolve(String id, String resolution) {
    return (_db.update(
      _db.cloudConflicts,
    )..where((tbl) => tbl.id.equals(id))).write(
      CloudConflictsCompanion(
        status: const Value('resolved'),
        resolution: Value(resolution),
        resolvedAt: Value(DateTime.now()),
      ),
    );
  }
}

class RecentLocation {
  const RecentLocation({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.address,
    this.source = 'manual',
    required this.lastUsedAt,
  });

  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String? address;
  final String source;
  final DateTime lastUsedAt;

  RecentLocation copyWith({
    String? name,
    String? address,
    String? source,
    DateTime? lastUsedAt,
  }) {
    return RecentLocation(
      id: id,
      name: name ?? this.name,
      latitude: latitude,
      longitude: longitude,
      address: address ?? this.address,
      source: source ?? this.source,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'latitude': latitude,
    'longitude': longitude,
    'address': address,
    'source': source,
    'lastUsedAt': lastUsedAt.toIso8601String(),
  };

  static RecentLocation? fromJson(Map<String, dynamic> json) {
    final lat = (json['latitude'] as num?)?.toDouble();
    final lng = (json['longitude'] as num?)?.toDouble();
    final lastUsed = DateTime.tryParse(json['lastUsedAt']?.toString() ?? '');
    if (lat == null || lng == null || lastUsed == null) return null;
    return RecentLocation(
      id: json['id']?.toString() ?? const Uuid().v4(),
      name: json['name']?.toString() ?? '位置',
      latitude: lat,
      longitude: lng,
      address: json['address']?.toString(),
      source: json['source']?.toString() ?? 'manual',
      lastUsedAt: lastUsed,
    );
  }
}

String mealTypeFor(DateTime time) {
  final hour = time.hour;
  if (hour < 10) return '早餐';
  if (hour < 14) return '午餐';
  if (hour < 21) return '晚餐';
  return '夜宵';
}

class VoteOptionDraft {
  const VoteOptionDraft({
    required this.targetType,
    required this.targetId,
    required this.title,
    this.price,
    this.distanceKm,
  });

  final String targetType;
  final String targetId;
  final String title;
  final int? price;
  final double? distanceKm;
}

class VoteDraft {
  const VoteDraft({
    required this.optionTargetId,
    required this.voterName,
    required this.score,
    required this.isRejected,
  });

  final String optionTargetId;
  final String voterName;
  final double score;
  final bool isRejected;
}

String encodeMap(Map<String, double> map) => jsonEncode(map);

Map<String, double> decodeMap(String json) {
  final parsed = jsonDecodeSafe(json);
  if (parsed is! Map) return {};
  return parsed.map(
    (key, value) => MapEntry(key.toString(), (value as num).toDouble()),
  );
}

Object? jsonDecodeSafe(String source) {
  try {
    return const JsonDecoder().convert(source);
  } catch (_) {
    return null;
  }
}
