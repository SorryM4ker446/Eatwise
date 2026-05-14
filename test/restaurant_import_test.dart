import 'package:drift/native.dart';
import 'package:eatable/core/services/place_search_service.dart';
import 'package:eatable/features/shared/data/app_database.dart';
import 'package:eatable/features/shared/data/repositories.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late CatalogRepository repo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = CatalogRepository(db);
  });

  tearDown(() => db.close());

  test('nearby restaurant import stores source metadata', () async {
    final result = await repo.importNearbyRestaurant(
      const NearbyRestaurant(
        source: 'openstreetmap',
        sourcePoiId: 'poi-1',
        name: '测试小馆',
        category: 'restaurant',
        address: '测试地址',
        latitude: 31.2,
        longitude: 121.4,
        rating: 4.2,
        phone: '123456',
        openingHours: 'Mo-Fr 10:00-20:00',
        rawJson: {'id': 'poi-1'},
      ),
    );

    final restaurants = await repo.getRestaurants();
    expect(result.status, RestaurantImportStatus.created);
    expect(restaurants.single.source, 'openstreetmap');
    expect(restaurants.single.sourcePoiId, 'poi-1');
    expect(restaurants.single.externalRating, 4.2);
    expect(restaurants.single.phone, '123456');
    expect(restaurants.single.rawJson, contains('poi-1'));
  });

  test(
    'same source poi updates existing restaurant instead of duplicating',
    () async {
      const first = NearbyRestaurant(
        source: 'openstreetmap',
        sourcePoiId: 'poi-1',
        name: '测试小馆',
        category: 'restaurant',
        address: '旧地址',
        latitude: 31.2,
        longitude: 121.4,
      );
      const second = NearbyRestaurant(
        source: 'openstreetmap',
        sourcePoiId: 'poi-1',
        name: '测试小馆新名',
        category: 'restaurant',
        address: '新地址',
        latitude: 31.21,
        longitude: 121.41,
      );

      await repo.importNearbyRestaurant(first);
      final result = await repo.importNearbyRestaurant(second);

      final restaurants = await repo.getRestaurants();
      expect(result.status, RestaurantImportStatus.updated);
      expect(restaurants, hasLength(1));
      expect(restaurants.single.name, '测试小馆新名');
      expect(restaurants.single.address, '新地址');
    },
  );

  test(
    'same meituan shop id updates existing restaurant instead of duplicating',
    () async {
      const first = NearbyRestaurant(
        source: 'meituan',
        sourcePoiId: 'poi-1',
        name: '美团小馆',
        category: 'restaurant',
        address: '旧地址',
        latitude: 31.2,
        longitude: 121.4,
        meituanShopId: 'shop-1',
        meituanWebUrl: 'https://www.meituan.com/shop/1',
        platformStatus: MerchantPlatformStatus.meituanVerified,
      );
      const second = NearbyRestaurant(
        source: 'meituan',
        sourcePoiId: 'poi-2',
        name: '美团小馆新名',
        category: 'restaurant',
        address: '新地址',
        latitude: 31.21,
        longitude: 121.41,
        meituanShopId: 'shop-1',
        meituanDeepLink: 'imeituan://shop/1',
      );

      await repo.importNearbyRestaurant(first);
      final result = await repo.importNearbyRestaurant(second);

      final restaurants = await repo.getRestaurants();
      expect(result.status, RestaurantImportStatus.updated);
      expect(restaurants, hasLength(1));
      expect(restaurants.single.name, '美团小馆新名');
      expect(restaurants.single.meituanShopId, 'shop-1');
      expect(
        restaurants.single.meituanWebUrl,
        'https://www.meituan.com/shop/1',
      );
      expect(restaurants.single.meituanDeepLink, 'imeituan://shop/1');
      expect(restaurants.single.platformStatus, 'meituanVerified');
    },
  );

  test(
    'similar name and close coordinates are detected as duplicate',
    () async {
      await repo.addRestaurant(
        name: '青禾轻食',
        category: '轻食',
        latitude: 31.2001,
        longitude: 121.4001,
      );

      final result = await repo.importNearbyRestaurant(
        const NearbyRestaurant(
          source: 'openstreetmap',
          sourcePoiId: 'poi-2',
          name: '青禾轻食店',
          category: 'restaurant',
          address: '附近',
          latitude: 31.2002,
          longitude: 121.4002,
        ),
      );

      expect(result.status, RestaurantImportStatus.duplicate);
      expect(await repo.getRestaurants(), hasLength(1));
    },
  );

  test('duplicate preview explains likely duplicate reason', () async {
    await repo.addRestaurant(
      name: '青禾轻食',
      category: '轻食',
      latitude: 31.2001,
      longitude: 121.4001,
    );

    final preview = await repo.dedupePreview(
      const NearbyRestaurant(
        source: 'openstreetmap',
        name: '青禾轻食店',
        category: 'restaurant',
        address: '附近',
        latitude: 31.2002,
        longitude: 121.4002,
      ),
    );

    expect(preview, isNotNull);
    expect(preview!.reason, '名称和位置接近');
  });

  test('batch import applies tags and duplicate action', () async {
    await repo.addRestaurant(
      name: '青禾轻食',
      category: '轻食',
      latitude: 31.2001,
      longitude: 121.4001,
    );

    final summary = await repo.importNearbyRestaurants(
      const [
        NearbyRestaurant(
          source: 'openstreetmap',
          name: '青禾轻食店',
          category: 'restaurant',
          address: '附近',
          latitude: 31.2002,
          longitude: 121.4002,
        ),
        NearbyRestaurant(
          source: 'openstreetmap',
          sourcePoiId: 'new-1',
          name: '新店',
          category: 'restaurant',
          address: '远处',
          latitude: 31.3,
          longitude: 121.5,
        ),
      ],
      tags: const ['午餐'],
      duplicateAction: DuplicateImportAction.updateExisting,
    );

    final restaurants = await repo.getRestaurants();
    expect(summary.updated, 1);
    expect(summary.created, 1);
    expect(
      restaurants.any((item) => decodeTags(item.tagsJson).contains('午餐')),
      isTrue,
    );
  });

  test('food item image url is saved and updated', () async {
    await repo.addFoodItem(
      name: '番茄鸡蛋饭',
      price: 20,
      imageUrl: 'https://example.com/food.jpg',
    );
    final created = (await repo.getFoodItems()).single;
    expect(created.imageUrl, 'https://example.com/food.jpg');

    await repo.updateFoodItem(
      id: created.id,
      name: '番茄鸡蛋饭',
      price: 22,
      imageUrl: 'https://example.com/new.jpg',
    );

    final updated = (await repo.getFoodItems()).single;
    expect(updated.imageUrl, 'https://example.com/new.jpg');
  });
}
