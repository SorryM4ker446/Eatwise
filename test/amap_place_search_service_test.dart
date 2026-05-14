import 'package:eatable/core/services/place_search_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('amap poi parser maps restaurant fields', () {
    final item = AmapRestaurantSource.parsePoi(
      {
        'id': 'B001',
        'name': '测试川菜馆',
        'type': '餐饮服务;中餐厅;川菜',
        'address': '测试路 1 号',
        'location': '121.4001,31.2001',
        'distance': '356',
        'tel': '021-12345678',
        'biz_ext': {'cost': '48', 'rating': '4.6', 'open_time': '10:00-22:00'},
        'photos': [
          {'url': 'https://example.com/photo.jpg'},
        ],
      },
      originLatitude: 31.2,
      originLongitude: 121.4,
    );

    expect(item.source, 'amap');
    expect(item.sourcePoiId, 'B001');
    expect(item.name, '测试川菜馆');
    expect(item.category, '餐饮服务;中餐厅;川菜');
    expect(item.address, '测试路 1 号');
    expect(item.longitude, 121.4001);
    expect(item.latitude, 31.2001);
    expect(item.distanceMeters, 356);
    expect(item.averagePrice, 48);
    expect(item.rating, 4.6);
    expect(item.phone, '021-12345678');
    expect(item.imageUrl, 'https://example.com/photo.jpg');
    expect(item.openingHours, '10:00-22:00');
  });

  test('amap poi parser accepts list address fields', () {
    final item = AmapRestaurantSource.parsePoi({
      'name': '测试餐厅',
      'location': '121.4,31.2',
      'address': ['A 座', '1 层'],
    });

    expect(item.address, 'A 座 1 层');
  });
}
