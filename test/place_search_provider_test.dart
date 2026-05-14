import 'package:drift/native.dart';
import 'package:eatable/core/services/place_search_service.dart';
import 'package:eatable/features/shared/data/app_database.dart';
import 'package:eatable/features/shared/data/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('place search provider reuses main database preferences', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.seedIfNeeded();
    final container = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(() async {
      container.dispose();
      await db.close();
    });

    await container
        .read(preferenceRepositoryProvider)
        .save(amapWebServiceKey: 'main-db-key');

    final source = container.read(restaurantSourceProvider);
    expect(source, isA<PreferenceAwareRestaurantSource>());
    expect(
      await (source as PreferenceAwareRestaurantSource)
          .selectedSourceForTesting(),
      'amap',
    );
  });
}
