import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:dio/dio.dart';

import '../../features/shared/data/app_database.dart';
import '../utils/geo.dart';

abstract class RestaurantSource {
  String get sourceName;

  Future<List<NearbyRestaurant>> searchNearby({
    double? latitude,
    double? longitude,
    int radiusMeters = 1000,
    String keyword = '餐厅',
  });

  Future<NearbyRestaurant> fetchDetails(NearbyRestaurant place) async {
    return place;
  }
}

enum MerchantPlatformStatus { unknown, meituanLinked, meituanVerified }

class PlaceSearchConfigurationException implements Exception {
  const PlaceSearchConfigurationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class PlaceSearchException implements Exception {
  const PlaceSearchException(this.message);

  final String message;

  @override
  String toString() => message;
}

class NearbyRestaurant {
  const NearbyRestaurant({
    required this.source,
    this.sourcePoiId,
    required this.name,
    this.category,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.distanceMeters,
    this.averagePrice,
    this.rating,
    this.phone,
    this.openingHours,
    this.imageUrl,
    this.meituanShopId,
    this.meituanDeepLink,
    this.meituanWebUrl,
    this.meituanVerifiedAt,
    this.platformStatus = MerchantPlatformStatus.unknown,
    this.rawJson,
  });

  final String source;
  final String? sourcePoiId;
  final String name;
  final String? category;
  final String address;
  final double latitude;
  final double longitude;
  final int? distanceMeters;
  final int? averagePrice;
  final double? rating;
  final String? phone;
  final String? openingHours;
  final String? imageUrl;
  final String? meituanShopId;
  final String? meituanDeepLink;
  final String? meituanWebUrl;
  final DateTime? meituanVerifiedAt;
  final MerchantPlatformStatus platformStatus;
  final Map<String, dynamic>? rawJson;

  String get rawJsonString => rawJson == null ? '{}' : jsonEncode(rawJson);

  NearbyRestaurant copyWith({
    String? source,
    String? sourcePoiId,
    String? name,
    String? category,
    String? address,
    double? latitude,
    double? longitude,
    int? distanceMeters,
    int? averagePrice,
    double? rating,
    String? phone,
    String? openingHours,
    String? imageUrl,
    String? meituanShopId,
    String? meituanDeepLink,
    String? meituanWebUrl,
    DateTime? meituanVerifiedAt,
    MerchantPlatformStatus? platformStatus,
    Map<String, dynamic>? rawJson,
  }) {
    return NearbyRestaurant(
      source: source ?? this.source,
      sourcePoiId: sourcePoiId ?? this.sourcePoiId,
      name: name ?? this.name,
      category: category ?? this.category,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      averagePrice: averagePrice ?? this.averagePrice,
      rating: rating ?? this.rating,
      phone: phone ?? this.phone,
      openingHours: openingHours ?? this.openingHours,
      imageUrl: imageUrl ?? this.imageUrl,
      meituanShopId: meituanShopId ?? this.meituanShopId,
      meituanDeepLink: meituanDeepLink ?? this.meituanDeepLink,
      meituanWebUrl: meituanWebUrl ?? this.meituanWebUrl,
      meituanVerifiedAt: meituanVerifiedAt ?? this.meituanVerifiedAt,
      platformStatus: platformStatus ?? this.platformStatus,
      rawJson: rawJson ?? this.rawJson,
    );
  }
}

class OpenStreetMapRestaurantSource implements RestaurantSource {
  OpenStreetMapRestaurantSource(this._dio);

  final Dio _dio;

  @override
  String get sourceName => 'openstreetmap';

  @override
  Future<List<NearbyRestaurant>> searchNearby({
    double? latitude,
    double? longitude,
    int radiusMeters = 1000,
    String keyword = '餐厅',
  }) async {
    if (keyword.trim().isEmpty) return const [];
    final queryParameters = <String, Object?>{
      'q': keyword,
      'format': 'jsonv2',
      'limit': 10,
      'addressdetails': 1,
      'extratags': 1,
    };
    if (latitude != null && longitude != null) {
      final degreeRadius = radiusMeters / 111320;
      queryParameters.addAll({
        'bounded': 1,
        'viewbox': [
          longitude - degreeRadius,
          latitude + degreeRadius,
          longitude + degreeRadius,
          latitude - degreeRadius,
        ].join(','),
      });
    }
    final response = await _dio.get<List<dynamic>>(
      'https://nominatim.openstreetmap.org/search',
      queryParameters: queryParameters,
    );
    final data = response.data ?? const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map((item) {
          final display = item['display_name']?.toString() ?? keyword;
          final lat = double.tryParse(item['lat']?.toString() ?? '') ?? 0;
          final lon = double.tryParse(item['lon']?.toString() ?? '') ?? 0;
          final extras = item['extratags'] is Map
              ? item['extratags'] as Map
              : const {};
          final distance = latitude == null || longitude == null
              ? null
              : (distanceKm(
                          fromLat: latitude,
                          fromLng: longitude,
                          toLat: lat,
                          toLng: lon,
                        ) *
                        1000)
                    .round();
          return NearbyRestaurant(
            source: sourceName,
            sourcePoiId: item['osm_id']?.toString(),
            name: item['name']?.toString().trim().isNotEmpty == true
                ? item['name'].toString()
                : display.split(',').first,
            category: item['type']?.toString(),
            address: display,
            latitude: lat,
            longitude: lon,
            distanceMeters: distance,
            phone:
                extras['phone']?.toString() ??
                extras['contact:phone']?.toString(),
            openingHours: extras['opening_hours']?.toString(),
            rawJson: item,
          );
        })
        .where((item) => item.latitude != 0 || item.longitude != 0)
        .toList();
  }

  @override
  Future<NearbyRestaurant> fetchDetails(NearbyRestaurant place) async => place;
}

class AmapRestaurantSource implements RestaurantSource {
  AmapRestaurantSource(this._dio, this._db);

  final Dio _dio;
  final AppDatabase _db;

  static const restaurantTypeCode = '050000';

  @override
  String get sourceName => 'amap';

  @override
  Future<List<NearbyRestaurant>> searchNearby({
    double? latitude,
    double? longitude,
    int radiusMeters = 1000,
    String keyword = '餐厅',
  }) async {
    final key = await _apiKey();
    if (key == null) {
      throw const PlaceSearchConfigurationException('请先在设置里填写高德 Web服务 Key。');
    }
    final trimmed = keyword.trim().isEmpty ? '餐厅' : keyword.trim();
    final endpoint = latitude == null || longitude == null
        ? 'https://restapi.amap.com/v3/place/text'
        : 'https://restapi.amap.com/v3/place/around';
    final queryParameters = <String, Object?>{
      'key': key,
      'keywords': trimmed,
      'types': restaurantTypeCode,
      'offset': 20,
      'page': 1,
      'extensions': 'all',
      'output': 'json',
    };
    if (latitude != null && longitude != null) {
      queryParameters.addAll({
        'location': '$longitude,$latitude',
        'radius': radiusMeters.clamp(100, 40000),
        'sortrule': 'distance',
      });
    }
    final response = await _dio.get<Map<String, dynamic>>(
      endpoint,
      queryParameters: queryParameters,
    );
    final body = response.data ?? const <String, dynamic>{};
    if (body['status']?.toString() != '1') {
      throw PlaceSearchException(body['info']?.toString() ?? '高德地点搜索失败。');
    }
    final pois = body['pois'];
    if (pois is! List) return const [];
    return pois
        .whereType<Map<String, dynamic>>()
        .map(
          (item) => parsePoi(
            item,
            originLatitude: latitude,
            originLongitude: longitude,
          ),
        )
        .where((item) => item.latitude != 0 || item.longitude != 0)
        .toList();
  }

  Future<String?> _apiKey() async {
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingleOrNull();
    final key = pref?.amapWebServiceKey?.trim();
    return key == null || key.isEmpty ? null : key;
  }

  Future<String?> apiKeyForTesting() => _apiKey();

  @override
  Future<NearbyRestaurant> fetchDetails(NearbyRestaurant place) async {
    if (place.sourcePoiId == null || place.sourcePoiId!.trim().isEmpty) {
      return place;
    }
    final key = await _apiKey();
    if (key == null) {
      throw const PlaceSearchConfigurationException('请先在设置里填写高德 Web服务 Key。');
    }
    final response = await _dio.get<Map<String, dynamic>>(
      'https://restapi.amap.com/v3/place/detail',
      queryParameters: {
        'key': key,
        'id': place.sourcePoiId,
        'extensions': 'all',
        'output': 'json',
      },
    );
    final body = response.data ?? const <String, dynamic>{};
    if (body['status']?.toString() != '1') {
      throw PlaceSearchException(body['info']?.toString() ?? '高德地点详情获取失败。');
    }
    final pois = body['pois'];
    if (pois is! List || pois.isEmpty || pois.first is! Map) return place;
    final detail = parsePoi(
      Map<String, dynamic>.from(pois.first as Map),
      originLatitude: place.latitude,
      originLongitude: place.longitude,
    );
    return detail.copyWith(
      distanceMeters: place.distanceMeters,
      rawJson: {'search': place.rawJson, 'detail': detail.rawJson},
    );
  }

  static NearbyRestaurant parsePoi(
    Map<String, dynamic> item, {
    double? originLatitude,
    double? originLongitude,
  }) {
    final location =
        item['location']?.toString().split(',') ?? const <String>[];
    final lon = location.isNotEmpty ? double.tryParse(location[0]) ?? 0.0 : 0.0;
    final lat = location.length > 1 ? double.tryParse(location[1]) ?? 0.0 : 0.0;
    final business = item['biz_ext'] is Map ? item['biz_ext'] as Map : const {};
    final photos = item['photos'] is List ? item['photos'] as List : const [];
    final firstPhoto = photos.whereType<Map>().firstOrNull;
    final openingHours = _firstString([
      business['open_time'],
      business['opentime'],
      business['openTime'],
      item['opentime_today'],
      item['opentime_week'],
      item['opening_hours'],
    ]);
    final distance =
        int.tryParse(item['distance']?.toString() ?? '') ??
        (originLatitude == null || originLongitude == null
            ? null
            : (distanceKm(
                        fromLat: originLatitude,
                        fromLng: originLongitude,
                        toLat: lat,
                        toLng: lon,
                      ) *
                      1000)
                  .round());
    return NearbyRestaurant(
      source: 'amap',
      sourcePoiId: item['id']?.toString(),
      name: item['name']?.toString() ?? '未命名餐厅',
      category: item['type']?.toString(),
      address: _stringField(item['address']),
      latitude: lat,
      longitude: lon,
      distanceMeters: distance,
      averagePrice: int.tryParse(business['cost']?.toString() ?? ''),
      rating: double.tryParse(business['rating']?.toString() ?? ''),
      phone: _stringField(item['tel']).isEmpty
          ? null
          : _stringField(item['tel']),
      openingHours: openingHours,
      imageUrl: firstPhoto?['url']?.toString(),
      rawJson: item,
    );
  }

  static String? _firstString(List<Object?> values) {
    for (final value in values) {
      final text = _stringField(value).trim();
      if (text.isNotEmpty && text != '[]') return text;
    }
    return null;
  }

  static String _stringField(Object? value) {
    if (value == null) return '';
    if (value is List) return value.whereType<String>().join(' ');
    return value.toString();
  }
}

class PreferenceAwareRestaurantSource implements RestaurantSource {
  PreferenceAwareRestaurantSource(this._dio, this._db);

  final Dio _dio;
  final AppDatabase _db;

  @override
  String get sourceName => 'preference';

  @override
  Future<List<NearbyRestaurant>> searchNearby({
    double? latitude,
    double? longitude,
    int radiusMeters = 1000,
    String keyword = '餐厅',
  }) {
    return _currentSource().searchNearby(
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      keyword: keyword,
    );
  }

  @override
  Future<NearbyRestaurant> fetchDetails(NearbyRestaurant place) {
    final source = place.source == 'openstreetmap'
        ? OpenStreetMapRestaurantSource(_dio)
        : AmapRestaurantSource(_dio, _db);
    return source.fetchDetails(place);
  }

  Future<String> selectedSourceForTesting() async {
    return (await _mapSource()) == 'openstreetmap' ? 'openstreetmap' : 'amap';
  }

  RestaurantSource _currentSource() {
    return _PreferenceDeferredSource(_dio, _db);
  }

  Future<String> _mapSource() async {
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingleOrNull();
    return pref?.mapSource ?? 'amap';
  }
}

class _PreferenceDeferredSource implements RestaurantSource {
  _PreferenceDeferredSource(this._dio, this._db);

  final Dio _dio;
  final AppDatabase _db;

  @override
  String get sourceName => 'preference';

  @override
  Future<List<NearbyRestaurant>> searchNearby({
    double? latitude,
    double? longitude,
    int radiusMeters = 1000,
    String keyword = '餐厅',
  }) async {
    final pref =
        await (_db.select(_db.userPreferences)
              ..where((tbl) => tbl.id.equals(AppDatabase.defaultPreferenceId)))
            .getSingleOrNull();
    final source = pref?.mapSource == 'openstreetmap'
        ? OpenStreetMapRestaurantSource(_dio)
        : AmapRestaurantSource(_dio, _db);
    return source.searchNearby(
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      keyword: keyword,
    );
  }

  @override
  Future<NearbyRestaurant> fetchDetails(NearbyRestaurant place) {
    final source = place.source == 'openstreetmap'
        ? OpenStreetMapRestaurantSource(_dio)
        : AmapRestaurantSource(_dio, _db);
    return source.fetchDetails(place);
  }
}

class MeituanRestaurantSource implements RestaurantSource {
  const MeituanRestaurantSource({this.enabled = false});

  final bool enabled;

  @override
  String get sourceName => 'meituan';

  @override
  Future<List<NearbyRestaurant>> searchNearby({
    double? latitude,
    double? longitude,
    int radiusMeters = 1000,
    String keyword = '餐厅',
  }) async {
    if (!enabled) return const [];
    throw UnimplementedError(
      'Meituan source requires an officially authorized API integration.',
    );
  }

  @override
  Future<NearbyRestaurant> fetchDetails(NearbyRestaurant place) async => place;
}

class PlaceSearchService {
  PlaceSearchService(this._source);

  final RestaurantSource _source;

  Future<List<NearbyRestaurant>> search(
    String query, {
    double? latitude,
    double? longitude,
    int radiusMeters = 1000,
  }) {
    return _source.searchNearby(
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      keyword: query,
    );
  }

  Future<List<NearbyRestaurant>> searchByManualLocation(
    String query, {
    required double latitude,
    required double longitude,
    int radiusMeters = 1000,
  }) {
    return search(
      query,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
    );
  }

  Future<NearbyRestaurant> fetchDetails(NearbyRestaurant place) {
    return _source.fetchDetails(place);
  }
}
