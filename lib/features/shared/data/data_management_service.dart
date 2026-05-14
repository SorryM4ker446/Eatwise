import 'dart:convert';

import 'package:drift/drift.dart';

import 'app_database.dart';

enum DataExportScope {
  catalog,
  history,
  preferences,
  votes,
  all;

  String get label {
    return switch (this) {
      DataExportScope.catalog => '餐厅与菜品',
      DataExportScope.history => '历史记录',
      DataExportScope.preferences => '偏好设置',
      DataExportScope.votes => '投票记录',
      DataExportScope.all => '全部数据',
    };
  }
}

enum CsvExportTarget {
  restaurants,
  foodItems,
  mealRecords,
  voteRecords,
  preferences;

  String get label {
    return switch (this) {
      CsvExportTarget.restaurants => '餐厅',
      CsvExportTarget.foodItems => '菜品',
      CsvExportTarget.mealRecords => '历史',
      CsvExportTarget.voteRecords => '投票',
      CsvExportTarget.preferences => '偏好',
    };
  }
}

enum ClearDataScope {
  history,
  preferences,
  priorityFlags,
  votes,
  all;

  String get label {
    return switch (this) {
      ClearDataScope.history => '历史记录',
      ClearDataScope.preferences => '偏好设置',
      ClearDataScope.priorityFlags => '黑名单与低优先级',
      ClearDataScope.votes => '投票记录',
      ClearDataScope.all => '全部本地数据',
    };
  }
}

class DataExportService {
  const DataExportService(this._db);

  final AppDatabase _db;

  Future<DataExportPreview> previewJsonBackup(
    Set<DataExportScope> scopes,
  ) async {
    final resolved = _resolveScopes(scopes);
    return DataExportPreview(
      scopes: resolved,
      restaurants: resolved.contains(DataExportScope.catalog)
          ? await _db.select(_db.restaurants).get().then((rows) => rows.length)
          : 0,
      foodItems: resolved.contains(DataExportScope.catalog)
          ? await _db.select(_db.foodItems).get().then((rows) => rows.length)
          : 0,
      mealRecords: resolved.contains(DataExportScope.history)
          ? await _db.select(_db.mealRecords).get().then((rows) => rows.length)
          : 0,
      preferences: resolved.contains(DataExportScope.preferences)
          ? await _db
                .select(_db.userPreferences)
                .get()
                .then((rows) => rows.length)
          : 0,
      voteRooms: resolved.contains(DataExportScope.votes)
          ? await _db.select(_db.voteRooms).get().then((rows) => rows.length)
          : 0,
    );
  }

  Future<String> exportJsonBackup(Set<DataExportScope> scopes) async {
    final resolved = _resolveScopes(scopes);
    final payload = <String, Object?>{
      'schemaVersion': _db.schemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'scopes': resolved.map((item) => item.name).toList(),
    };
    if (resolved.contains(DataExportScope.catalog)) {
      payload['restaurants'] = (await _db.select(_db.restaurants).get())
          .map((e) => e.toJson())
          .toList();
      payload['foodItems'] = (await _db.select(_db.foodItems).get())
          .map((e) => e.toJson())
          .toList();
    }
    if (resolved.contains(DataExportScope.history)) {
      payload['mealRecords'] = (await _db.select(_db.mealRecords).get())
          .map((e) => e.toJson())
          .toList();
    }
    if (resolved.contains(DataExportScope.preferences)) {
      payload['preferences'] = (await _db.select(_db.userPreferences).get())
          .map((e) => e.toJson())
          .toList();
    }
    if (resolved.contains(DataExportScope.votes)) {
      payload['voteRooms'] = (await _db.select(_db.voteRooms).get())
          .map((e) => e.toJson())
          .toList();
      payload['voteOptions'] = (await _db.select(_db.voteOptions).get())
          .map((e) => e.toJson())
          .toList();
      payload['voteRecords'] = (await _db.select(_db.voteRecords).get())
          .map((e) => e.toJson())
          .toList();
    }
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<String> exportCsv(CsvExportTarget target) async {
    final rows = switch (target) {
      CsvExportTarget.restaurants =>
        (await _db.select(_db.restaurants).get())
            .map((e) => e.toJson())
            .toList(),
      CsvExportTarget.foodItems =>
        (await _db.select(_db.foodItems).get()).map((e) => e.toJson()).toList(),
      CsvExportTarget.mealRecords =>
        (await _db.select(_db.mealRecords).get())
            .map((e) => e.toJson())
            .toList(),
      CsvExportTarget.voteRecords =>
        (await _db.select(_db.voteRecords).get())
            .map((e) => e.toJson())
            .toList(),
      CsvExportTarget.preferences =>
        (await _db.select(_db.userPreferences).get())
            .map((e) => e.toJson())
            .toList(),
    };
    return _toCsv(rows);
  }

  Set<DataExportScope> _resolveScopes(Set<DataExportScope> scopes) {
    if (scopes.isEmpty || scopes.contains(DataExportScope.all)) {
      return {
        DataExportScope.catalog,
        DataExportScope.history,
        DataExportScope.preferences,
        DataExportScope.votes,
      };
    }
    return scopes;
  }

  String _toCsv(List<Map<String, dynamic>> rows) {
    if (rows.isEmpty) return '';
    final headers = <String>{};
    for (final row in rows) {
      headers.addAll(row.keys);
    }
    final ordered = headers.toList()..sort();
    final lines = <String>[
      ordered.map(_escape).join(','),
      for (final row in rows)
        ordered.map((key) => _escape(_value(row[key]))).join(','),
    ];
    return lines.join('\n');
  }

  String _value(Object? value) {
    if (value == null) return '';
    if (value is DateTime) return value.toIso8601String();
    if (value is Map || value is List) return jsonEncode(value);
    return value.toString();
  }

  String _escape(Object? value) {
    final text = value?.toString() ?? '';
    if (!text.contains(',') && !text.contains('"') && !text.contains('\n')) {
      return text;
    }
    return '"${text.replaceAll('"', '""')}"';
  }
}

class DataExportPreview {
  const DataExportPreview({
    required this.scopes,
    required this.restaurants,
    required this.foodItems,
    required this.mealRecords,
    required this.preferences,
    required this.voteRooms,
  });

  final Set<DataExportScope> scopes;
  final int restaurants;
  final int foodItems;
  final int mealRecords;
  final int preferences;
  final int voteRooms;

  int get totalRows =>
      restaurants + foodItems + mealRecords + preferences + voteRooms;

  String get summary {
    final parts = <String>[
      if (restaurants > 0) '$restaurants 个餐厅',
      if (foodItems > 0) '$foodItems 个菜品',
      if (mealRecords > 0) '$mealRecords 条历史',
      if (preferences > 0) '$preferences 条偏好',
      if (voteRooms > 0) '$voteRooms 个饭局',
    ];
    return parts.isEmpty ? '没有可导出的数据。' : parts.join('、');
  }
}

class DataMaintenanceService {
  const DataMaintenanceService(this._db);

  final AppDatabase _db;

  Future<ClearDataPreview> preview(ClearDataScope scope) async {
    return ClearDataPreview(
      scope: scope,
      restaurants: scope == ClearDataScope.all
          ? await _db.select(_db.restaurants).get().then((rows) => rows.length)
          : 0,
      foodItems: scope == ClearDataScope.all
          ? await _db.select(_db.foodItems).get().then((rows) => rows.length)
          : 0,
      mealRecords:
          scope == ClearDataScope.history || scope == ClearDataScope.all
          ? await _db.select(_db.mealRecords).get().then((rows) => rows.length)
          : 0,
      voteRooms: scope == ClearDataScope.votes || scope == ClearDataScope.all
          ? await _db.select(_db.voteRooms).get().then((rows) => rows.length)
          : 0,
      priorityRows: scope == ClearDataScope.priorityFlags
          ? await _priorityRows()
          : 0,
    );
  }

  Future<int> _priorityRows() async {
    final restaurants = await _db.select(_db.restaurants).get();
    final foods = await _db.select(_db.foodItems).get();
    return restaurants
            .where((item) => item.isBlocked || item.isLowPriority)
            .length +
        foods.where((item) => item.isBlocked || item.isLowPriority).length;
  }

  Future<void> clear(ClearDataScope scope) async {
    switch (scope) {
      case ClearDataScope.history:
        await _db.transaction(() async {
          await _db.delete(_db.recommendationRejections).go();
          await _db.delete(_db.mealRecords).go();
        });
      case ClearDataScope.preferences:
        await (_db.update(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .write(
              UserPreferencesCompanion(
                defaultBudget: const Value(50),
                defaultDistanceKm: const Value(3),
                defaultMealMode: const Value('都可以'),
                restrictionsJson: const Value('[]'),
                tagWeightsJson: const Value('{}'),
                customTagsJson: const Value('[]'),
                aiEnabled: const Value(false),
                recommendationProfile: const Value('balanced'),
                monthlyBudget: const Value(null),
                updatedAt: Value(DateTime.now()),
              ),
            );
      case ClearDataScope.priorityFlags:
        await _db.transaction(() async {
          await _db
              .update(_db.restaurants)
              .write(
                RestaurantsCompanion(
                  isBlocked: const Value(false),
                  isLowPriority: const Value(false),
                  updatedAt: Value(DateTime.now()),
                ),
              );
          await _db
              .update(_db.foodItems)
              .write(
                FoodItemsCompanion(
                  isBlocked: const Value(false),
                  isLowPriority: const Value(false),
                  updatedAt: Value(DateTime.now()),
                ),
              );
        });
      case ClearDataScope.votes:
        await _db.transaction(() async {
          await _db.delete(_db.voteRecords).go();
          await _db.delete(_db.voteOptions).go();
          await _db.delete(_db.voteRooms).go();
        });
      case ClearDataScope.all:
        await _db.clearUserData();
    }
  }
}

class ClearDataPreview {
  const ClearDataPreview({
    required this.scope,
    required this.restaurants,
    required this.foodItems,
    required this.mealRecords,
    required this.voteRooms,
    required this.priorityRows,
  });

  final ClearDataScope scope;
  final int restaurants;
  final int foodItems;
  final int mealRecords;
  final int voteRooms;
  final int priorityRows;

  String get summary {
    return switch (scope) {
      ClearDataScope.history => '将清理 $mealRecords 条历史记录和短期跳过记录。',
      ClearDataScope.preferences => '将重置预算、忌口、标签权重、自定义标签和推荐偏好；云配置会保留。',
      ClearDataScope.priorityFlags => '将恢复 $priorityRows 个黑名单或低优先级标记。',
      ClearDataScope.votes => '将清理 $voteRooms 个本地投票房间及其票据。',
      ClearDataScope.all =>
        '将清理 $restaurants 个餐厅、$foodItems 个菜品、$mealRecords 条历史和 $voteRooms 个饭局。',
    };
  }
}
