import 'package:drift/native.dart';
import 'package:eatable/features/catalog/presentation/catalog_page.dart';
import 'package:eatable/features/shared/data/app_database.dart';
import 'package:eatable/features/shared/data/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Catalog exposes tag manager and quick add entry points', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    await database.seedIfNeeded();
    addTearDown(database.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const MaterialApp(home: CatalogPage()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('餐厅与菜品'), findsOneWidget);
    expect(find.byTooltip('标签管理'), findsOneWidget);
    expect(find.byTooltip('快速添加'), findsOneWidget);

    await tester.tap(find.byTooltip('标签管理'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('标签管理'), findsOneWidget);
    expect(find.text('新增自定义标签'), findsOneWidget);
  }, skip: true);
}
