import 'dart:convert';

import 'package:drift/native.dart';
import 'package:eatable/core/services/cloud_sync_service.dart';
import 'package:eatable/features/shared/data/app_database.dart';
import 'package:eatable/features/shared/data/data_management_service.dart';
import 'package:eatable/features/shared/data/repositories.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.seedIfNeeded();
  });

  tearDown(() => db.close());

  test('json backup exports selected scopes only', () async {
    final service = DataExportService(db);

    final payload =
        jsonDecode(
              await service.exportJsonBackup({DataExportScope.preferences}),
            )
            as Map<String, dynamic>;

    expect(payload['schemaVersion'], 11);
    expect(payload['preferences'], isA<List>());
    expect(payload.containsKey('restaurants'), isFalse);
    expect(payload.containsKey('mealRecords'), isFalse);
  });

  test('csv export escapes commas and quotes', () async {
    await CatalogRepository(
      db,
    ).addRestaurant(name: '逗号,餐厅', category: '中餐', address: 'A "座"');

    final csv = await DataExportService(
      db,
    ).exportCsv(CsvExportTarget.restaurants);

    expect(csv, contains('"逗号,餐厅"'));
    expect(csv, contains('"A ""座"""'));
  });

  test(
    'selective clear resets priority flags without deleting catalog',
    () async {
      final repo = CatalogRepository(db);
      final food = (await db.select(db.foodItems).get()).first;
      await repo.updateFoodBlocked(food.id, true);
      await repo.updateFoodLowPriority(food.id, true);

      await DataMaintenanceService(db).clear(ClearDataScope.priorityFlags);

      final updated = await (db.select(
        db.foodItems,
      )..where((tbl) => tbl.id.equals(food.id))).getSingle();
      expect(updated.isBlocked, isFalse);
      expect(updated.isLowPriority, isFalse);
      expect(await repo.getFoodItems(), isNotEmpty);
    },
  );

  test('clearing preferences preserves cloud and amap configuration', () async {
    final prefs = PreferenceRepository(db);
    await prefs.save(
      supabaseUrl: 'https://example.supabase.co',
      supabaseAnonKey: 'anon',
      amapWebServiceKey: 'amap-key',
      monthlyBudget: 1800,
      recommendationProfile: 'healthFirst',
      customTags: ['砂锅', '卷饼'],
    );

    await DataMaintenanceService(db).clear(ClearDataScope.preferences);

    final updated = await prefs.get();
    expect(updated.supabaseUrl, 'https://example.supabase.co');
    expect(updated.supabaseAnonKey, 'anon');
    expect(updated.amapWebServiceKey, 'amap-key');
    expect(updated.recommendationProfile, 'balanced');
    expect(updated.monthlyBudget, isNull);
    expect(decodeTags(updated.customTagsJson), isEmpty);
  });

  test('custom tags can be added renamed and deleted', () async {
    final prefs = PreferenceRepository(db);

    await prefs.addCustomTag('砂锅');
    await prefs.addCustomTag('卷饼');
    await prefs.renameCustomTag('砂锅', '煲仔饭');
    await prefs.deleteCustomTag('卷饼');

    final updated = await prefs.get();
    expect(decodeTags(updated.customTagsJson), ['煲仔饭']);
  });

  test('feedback records preference signals by tag and target', () async {
    final prefs = PreferenceRepository(db);
    final food = (await db.select(db.foodItems).get()).first;

    await prefs.updateTagWeightsFromFeedback(
      tags: const ['面食'],
      rating: 4.5,
      regret: false,
      foodItemId: food.id,
    );

    final signals = await db.select(db.preferenceSignals).get();
    expect(
      signals.map((item) => item.targetType),
      containsAll(['tag', 'food']),
    );
    expect(signals.any((item) => item.tag == '面食'), isTrue);
    expect(signals.any((item) => item.targetId == food.id), isTrue);
  });

  test('cloud sync log records start and finish states', () async {
    final logs = CloudSyncLogRepository(db);

    final id = await logs.start(
      operation: 'syncNow',
      scope: 'all',
      conflictStrategy: 'updatedAtWins',
    );
    await logs.finish(id, success: false, message: '网络失败');

    final row = await (db.select(
      db.cloudSyncLogs,
    )..where((tbl) => tbl.id.equals(id))).getSingle();
    expect(row.status, 'failed');
    expect(row.message, '网络失败');
    expect(row.finishedAt, isNotNull);
  });

  test('export and clear previews summarize affected rows', () async {
    final exportPreview = await DataExportService(
      db,
    ).previewJsonBackup({DataExportScope.catalog, DataExportScope.history});
    final clearPreview = await DataMaintenanceService(
      db,
    ).preview(ClearDataScope.history);

    expect(exportPreview.totalRows, greaterThan(0));
    expect(exportPreview.summary, contains('餐厅'));
    expect(clearPreview.summary, contains('历史记录'));
  });

  test('recent locations can be added renamed and deleted', () async {
    final prefs = PreferenceRepository(db);
    final location = RecentLocation(
      id: 'loc-1',
      name: '公司',
      latitude: 31.2,
      longitude: 121.4,
      lastUsedAt: DateTime(2026, 5, 14),
    );

    await prefs.addRecentLocation(location);
    await prefs.renameRecentLocation('loc-1', '写字楼');
    var saved = prefs.decodeRecentLocations(await prefs.get());
    expect(saved.single.name, '写字楼');

    await prefs.deleteRecentLocation('loc-1');
    saved = prefs.decodeRecentLocations(await prefs.get());
    expect(saved, isEmpty);
  });

  test('cloud conflicts can be recorded and resolved', () async {
    final repo = CloudConflictRepository(db);
    final id = await repo.record(
      objectType: 'restaurant',
      objectId: 'r1',
      localPayload: const {'id': 'r1', 'name': '本地'},
      remotePayload: const {'id': 'r1', 'name': '云端'},
    );

    expect(await repo.getOpen(), hasLength(1));
    await repo.resolve(id, 'local');
    expect(await repo.getOpen(), isEmpty);
  });

  test('cloud service soft delete writes tombstone', () async {
    final restaurant = (await db.select(db.restaurants).get()).first;

    await CloudSyncService(
      db,
    ).softDelete(objectType: 'restaurant', objectId: restaurant.id);

    final updated = await (db.select(
      db.restaurants,
    )..where((tbl) => tbl.id.equals(restaurant.id))).getSingle();
    expect(updated.deletedAt, isNotNull);
  });
}
