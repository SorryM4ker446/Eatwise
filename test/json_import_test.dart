import 'dart:convert';

import 'package:drift/native.dart';
import 'package:eatable/features/shared/data/app_database.dart';
import 'package:eatable/features/shared/data/repositories.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.seedIfNeeded();
  });

  tearDown(() => db.close());

  test('export includes backup metadata', () async {
    final exported = jsonDecode(await db.exportJson()) as Map<String, dynamic>;

    expect(exported['schemaVersion'], 11);
    expect(exported['exportedAt'], isA<String>());
  });

  test('valid backup is imported transactionally', () async {
    final exported = await db.exportJson();
    await db.clearUserData();

    final result = await db.importJsonBackup(exported);

    expect(result.importedRows, greaterThan(0));
    expect(await CatalogRepository(db).getRestaurants(), isNotEmpty);
  });

  test('invalid json does not change existing data', () async {
    final before = (await CatalogRepository(db).getRestaurants()).length;

    expect(() => db.importJsonBackup('{nope'), throwsFormatException);
    expect((await CatalogRepository(db).getRestaurants()).length, before);
  });

  test('malformed backup list does not change existing data', () async {
    final before = (await CatalogRepository(db).getRestaurants()).length;

    expect(
      () => db.importJsonBackup(jsonEncode({'restaurants': 'bad'})),
      throwsFormatException,
    );
    expect((await CatalogRepository(db).getRestaurants()).length, before);
  });

  test('newer local row wins over older imported duplicate', () async {
    final exported = jsonDecode(await db.exportJson()) as Map<String, dynamic>;
    final restaurant =
        (exported['restaurants'] as List).first as Map<String, dynamic>;
    restaurant['name'] = '旧名字';
    restaurant['updatedAt'] = DateTime(2000).toIso8601String();

    await db.importJsonBackup(jsonEncode(exported));

    final restaurants = await CatalogRepository(db).getRestaurants();
    expect(restaurants.any((item) => item.name == '旧名字'), isFalse);
  });
}
