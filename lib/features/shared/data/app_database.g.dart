// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RestaurantsTable extends Restaurants
    with TableInfo<$RestaurantsTable, RestaurantRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RestaurantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averagePriceMeta = const VerificationMeta(
    'averagePrice',
  );
  @override
  late final GeneratedColumn<int> averagePrice = GeneratedColumn<int>(
    'average_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _supportedModesJsonMeta =
      const VerificationMeta('supportedModesJson');
  @override
  late final GeneratedColumn<String> supportedModesJson =
      GeneratedColumn<String>(
        'supported_modes_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourcePoiIdMeta = const VerificationMeta(
    'sourcePoiId',
  );
  @override
  late final GeneratedColumn<String> sourcePoiId = GeneratedColumn<String>(
    'source_poi_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceUpdatedAtMeta = const VerificationMeta(
    'sourceUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> sourceUpdatedAt =
      GeneratedColumn<DateTime>(
        'source_updated_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _externalRatingMeta = const VerificationMeta(
    'externalRating',
  );
  @override
  late final GeneratedColumn<double> externalRating = GeneratedColumn<double>(
    'external_rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openingHoursJsonMeta = const VerificationMeta(
    'openingHoursJson',
  );
  @override
  late final GeneratedColumn<String> openingHoursJson = GeneratedColumn<String>(
    'opening_hours_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawJsonMeta = const VerificationMeta(
    'rawJson',
  );
  @override
  late final GeneratedColumn<String> rawJson = GeneratedColumn<String>(
    'raw_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meituanShopIdMeta = const VerificationMeta(
    'meituanShopId',
  );
  @override
  late final GeneratedColumn<String> meituanShopId = GeneratedColumn<String>(
    'meituan_shop_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meituanDeepLinkMeta = const VerificationMeta(
    'meituanDeepLink',
  );
  @override
  late final GeneratedColumn<String> meituanDeepLink = GeneratedColumn<String>(
    'meituan_deep_link',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meituanWebUrlMeta = const VerificationMeta(
    'meituanWebUrl',
  );
  @override
  late final GeneratedColumn<String> meituanWebUrl = GeneratedColumn<String>(
    'meituan_web_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meituanVerifiedAtMeta = const VerificationMeta(
    'meituanVerifiedAt',
  );
  @override
  late final GeneratedColumn<DateTime> meituanVerifiedAt =
      GeneratedColumn<DateTime>(
        'meituan_verified_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _platformStatusMeta = const VerificationMeta(
    'platformStatus',
  );
  @override
  late final GeneratedColumn<String> platformStatus = GeneratedColumn<String>(
    'platform_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unknown'),
  );
  static const VerificationMeta _isBlockedMeta = const VerificationMeta(
    'isBlocked',
  );
  @override
  late final GeneratedColumn<bool> isBlocked = GeneratedColumn<bool>(
    'is_blocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_blocked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isLowPriorityMeta = const VerificationMeta(
    'isLowPriority',
  );
  @override
  late final GeneratedColumn<bool> isLowPriority = GeneratedColumn<bool>(
    'is_low_priority',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_low_priority" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    name,
    category,
    averagePrice,
    address,
    latitude,
    longitude,
    tagsJson,
    supportedModesJson,
    source,
    sourcePoiId,
    sourceUpdatedAt,
    externalRating,
    openingHoursJson,
    phone,
    imageUrl,
    rawJson,
    meituanShopId,
    meituanDeepLink,
    meituanWebUrl,
    meituanVerifiedAt,
    platformStatus,
    isBlocked,
    isLowPriority,
    remoteId,
    syncedAt,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'restaurants';
  @override
  VerificationContext validateIntegrity(
    Insertable<RestaurantRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('average_price')) {
      context.handle(
        _averagePriceMeta,
        averagePrice.isAcceptableOrUnknown(
          data['average_price']!,
          _averagePriceMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('supported_modes_json')) {
      context.handle(
        _supportedModesJsonMeta,
        supportedModesJson.isAcceptableOrUnknown(
          data['supported_modes_json']!,
          _supportedModesJsonMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('source_poi_id')) {
      context.handle(
        _sourcePoiIdMeta,
        sourcePoiId.isAcceptableOrUnknown(
          data['source_poi_id']!,
          _sourcePoiIdMeta,
        ),
      );
    }
    if (data.containsKey('source_updated_at')) {
      context.handle(
        _sourceUpdatedAtMeta,
        sourceUpdatedAt.isAcceptableOrUnknown(
          data['source_updated_at']!,
          _sourceUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('external_rating')) {
      context.handle(
        _externalRatingMeta,
        externalRating.isAcceptableOrUnknown(
          data['external_rating']!,
          _externalRatingMeta,
        ),
      );
    }
    if (data.containsKey('opening_hours_json')) {
      context.handle(
        _openingHoursJsonMeta,
        openingHoursJson.isAcceptableOrUnknown(
          data['opening_hours_json']!,
          _openingHoursJsonMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('raw_json')) {
      context.handle(
        _rawJsonMeta,
        rawJson.isAcceptableOrUnknown(data['raw_json']!, _rawJsonMeta),
      );
    }
    if (data.containsKey('meituan_shop_id')) {
      context.handle(
        _meituanShopIdMeta,
        meituanShopId.isAcceptableOrUnknown(
          data['meituan_shop_id']!,
          _meituanShopIdMeta,
        ),
      );
    }
    if (data.containsKey('meituan_deep_link')) {
      context.handle(
        _meituanDeepLinkMeta,
        meituanDeepLink.isAcceptableOrUnknown(
          data['meituan_deep_link']!,
          _meituanDeepLinkMeta,
        ),
      );
    }
    if (data.containsKey('meituan_web_url')) {
      context.handle(
        _meituanWebUrlMeta,
        meituanWebUrl.isAcceptableOrUnknown(
          data['meituan_web_url']!,
          _meituanWebUrlMeta,
        ),
      );
    }
    if (data.containsKey('meituan_verified_at')) {
      context.handle(
        _meituanVerifiedAtMeta,
        meituanVerifiedAt.isAcceptableOrUnknown(
          data['meituan_verified_at']!,
          _meituanVerifiedAtMeta,
        ),
      );
    }
    if (data.containsKey('platform_status')) {
      context.handle(
        _platformStatusMeta,
        platformStatus.isAcceptableOrUnknown(
          data['platform_status']!,
          _platformStatusMeta,
        ),
      );
    }
    if (data.containsKey('is_blocked')) {
      context.handle(
        _isBlockedMeta,
        isBlocked.isAcceptableOrUnknown(data['is_blocked']!, _isBlockedMeta),
      );
    }
    if (data.containsKey('is_low_priority')) {
      context.handle(
        _isLowPriorityMeta,
        isLowPriority.isAcceptableOrUnknown(
          data['is_low_priority']!,
          _isLowPriorityMeta,
        ),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RestaurantRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RestaurantRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      averagePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_price'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      supportedModesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supported_modes_json'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      sourcePoiId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_poi_id'],
      ),
      sourceUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}source_updated_at'],
      ),
      externalRating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}external_rating'],
      ),
      openingHoursJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opening_hours_json'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      rawJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_json'],
      ),
      meituanShopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meituan_shop_id'],
      ),
      meituanDeepLink: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meituan_deep_link'],
      ),
      meituanWebUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meituan_web_url'],
      ),
      meituanVerifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}meituan_verified_at'],
      ),
      platformStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform_status'],
      )!,
      isBlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blocked'],
      )!,
      isLowPriority: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_low_priority'],
      )!,
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $RestaurantsTable createAlias(String alias) {
    return $RestaurantsTable(attachedDatabase, alias);
  }
}

class RestaurantRow extends DataClass implements Insertable<RestaurantRow> {
  final String id;
  final String? ownerId;
  final String name;
  final String category;
  final int? averagePrice;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String tagsJson;
  final String supportedModesJson;
  final String? source;
  final String? sourcePoiId;
  final DateTime? sourceUpdatedAt;
  final double? externalRating;
  final String? openingHoursJson;
  final String? phone;
  final String? imageUrl;
  final String? rawJson;
  final String? meituanShopId;
  final String? meituanDeepLink;
  final String? meituanWebUrl;
  final DateTime? meituanVerifiedAt;
  final String platformStatus;
  final bool isBlocked;
  final bool isLowPriority;
  final String? remoteId;
  final DateTime? syncedAt;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const RestaurantRow({
    required this.id,
    this.ownerId,
    required this.name,
    required this.category,
    this.averagePrice,
    this.address,
    this.latitude,
    this.longitude,
    required this.tagsJson,
    required this.supportedModesJson,
    this.source,
    this.sourcePoiId,
    this.sourceUpdatedAt,
    this.externalRating,
    this.openingHoursJson,
    this.phone,
    this.imageUrl,
    this.rawJson,
    this.meituanShopId,
    this.meituanDeepLink,
    this.meituanWebUrl,
    this.meituanVerifiedAt,
    required this.platformStatus,
    required this.isBlocked,
    required this.isLowPriority,
    this.remoteId,
    this.syncedAt,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || ownerId != null) {
      map['owner_id'] = Variable<String>(ownerId);
    }
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || averagePrice != null) {
      map['average_price'] = Variable<int>(averagePrice);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['tags_json'] = Variable<String>(tagsJson);
    map['supported_modes_json'] = Variable<String>(supportedModesJson);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    if (!nullToAbsent || sourcePoiId != null) {
      map['source_poi_id'] = Variable<String>(sourcePoiId);
    }
    if (!nullToAbsent || sourceUpdatedAt != null) {
      map['source_updated_at'] = Variable<DateTime>(sourceUpdatedAt);
    }
    if (!nullToAbsent || externalRating != null) {
      map['external_rating'] = Variable<double>(externalRating);
    }
    if (!nullToAbsent || openingHoursJson != null) {
      map['opening_hours_json'] = Variable<String>(openingHoursJson);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || rawJson != null) {
      map['raw_json'] = Variable<String>(rawJson);
    }
    if (!nullToAbsent || meituanShopId != null) {
      map['meituan_shop_id'] = Variable<String>(meituanShopId);
    }
    if (!nullToAbsent || meituanDeepLink != null) {
      map['meituan_deep_link'] = Variable<String>(meituanDeepLink);
    }
    if (!nullToAbsent || meituanWebUrl != null) {
      map['meituan_web_url'] = Variable<String>(meituanWebUrl);
    }
    if (!nullToAbsent || meituanVerifiedAt != null) {
      map['meituan_verified_at'] = Variable<DateTime>(meituanVerifiedAt);
    }
    map['platform_status'] = Variable<String>(platformStatus);
    map['is_blocked'] = Variable<bool>(isBlocked);
    map['is_low_priority'] = Variable<bool>(isLowPriority);
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RestaurantsCompanion toCompanion(bool nullToAbsent) {
    return RestaurantsCompanion(
      id: Value(id),
      ownerId: ownerId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerId),
      name: Value(name),
      category: Value(category),
      averagePrice: averagePrice == null && nullToAbsent
          ? const Value.absent()
          : Value(averagePrice),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      tagsJson: Value(tagsJson),
      supportedModesJson: Value(supportedModesJson),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      sourcePoiId: sourcePoiId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourcePoiId),
      sourceUpdatedAt: sourceUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUpdatedAt),
      externalRating: externalRating == null && nullToAbsent
          ? const Value.absent()
          : Value(externalRating),
      openingHoursJson: openingHoursJson == null && nullToAbsent
          ? const Value.absent()
          : Value(openingHoursJson),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      rawJson: rawJson == null && nullToAbsent
          ? const Value.absent()
          : Value(rawJson),
      meituanShopId: meituanShopId == null && nullToAbsent
          ? const Value.absent()
          : Value(meituanShopId),
      meituanDeepLink: meituanDeepLink == null && nullToAbsent
          ? const Value.absent()
          : Value(meituanDeepLink),
      meituanWebUrl: meituanWebUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(meituanWebUrl),
      meituanVerifiedAt: meituanVerifiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(meituanVerifiedAt),
      platformStatus: Value(platformStatus),
      isBlocked: Value(isBlocked),
      isLowPriority: Value(isLowPriority),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RestaurantRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RestaurantRow(
      id: serializer.fromJson<String>(json['id']),
      ownerId: serializer.fromJson<String?>(json['ownerId']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      averagePrice: serializer.fromJson<int?>(json['averagePrice']),
      address: serializer.fromJson<String?>(json['address']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      supportedModesJson: serializer.fromJson<String>(
        json['supportedModesJson'],
      ),
      source: serializer.fromJson<String?>(json['source']),
      sourcePoiId: serializer.fromJson<String?>(json['sourcePoiId']),
      sourceUpdatedAt: serializer.fromJson<DateTime?>(json['sourceUpdatedAt']),
      externalRating: serializer.fromJson<double?>(json['externalRating']),
      openingHoursJson: serializer.fromJson<String?>(json['openingHoursJson']),
      phone: serializer.fromJson<String?>(json['phone']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      rawJson: serializer.fromJson<String?>(json['rawJson']),
      meituanShopId: serializer.fromJson<String?>(json['meituanShopId']),
      meituanDeepLink: serializer.fromJson<String?>(json['meituanDeepLink']),
      meituanWebUrl: serializer.fromJson<String?>(json['meituanWebUrl']),
      meituanVerifiedAt: serializer.fromJson<DateTime?>(
        json['meituanVerifiedAt'],
      ),
      platformStatus: serializer.fromJson<String>(json['platformStatus']),
      isBlocked: serializer.fromJson<bool>(json['isBlocked']),
      isLowPriority: serializer.fromJson<bool>(json['isLowPriority']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerId': serializer.toJson<String?>(ownerId),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'averagePrice': serializer.toJson<int?>(averagePrice),
      'address': serializer.toJson<String?>(address),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'supportedModesJson': serializer.toJson<String>(supportedModesJson),
      'source': serializer.toJson<String?>(source),
      'sourcePoiId': serializer.toJson<String?>(sourcePoiId),
      'sourceUpdatedAt': serializer.toJson<DateTime?>(sourceUpdatedAt),
      'externalRating': serializer.toJson<double?>(externalRating),
      'openingHoursJson': serializer.toJson<String?>(openingHoursJson),
      'phone': serializer.toJson<String?>(phone),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'rawJson': serializer.toJson<String?>(rawJson),
      'meituanShopId': serializer.toJson<String?>(meituanShopId),
      'meituanDeepLink': serializer.toJson<String?>(meituanDeepLink),
      'meituanWebUrl': serializer.toJson<String?>(meituanWebUrl),
      'meituanVerifiedAt': serializer.toJson<DateTime?>(meituanVerifiedAt),
      'platformStatus': serializer.toJson<String>(platformStatus),
      'isBlocked': serializer.toJson<bool>(isBlocked),
      'isLowPriority': serializer.toJson<bool>(isLowPriority),
      'remoteId': serializer.toJson<String?>(remoteId),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RestaurantRow copyWith({
    String? id,
    Value<String?> ownerId = const Value.absent(),
    String? name,
    String? category,
    Value<int?> averagePrice = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? tagsJson,
    String? supportedModesJson,
    Value<String?> source = const Value.absent(),
    Value<String?> sourcePoiId = const Value.absent(),
    Value<DateTime?> sourceUpdatedAt = const Value.absent(),
    Value<double?> externalRating = const Value.absent(),
    Value<String?> openingHoursJson = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    Value<String?> rawJson = const Value.absent(),
    Value<String?> meituanShopId = const Value.absent(),
    Value<String?> meituanDeepLink = const Value.absent(),
    Value<String?> meituanWebUrl = const Value.absent(),
    Value<DateTime?> meituanVerifiedAt = const Value.absent(),
    String? platformStatus,
    bool? isBlocked,
    bool? isLowPriority,
    Value<String?> remoteId = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => RestaurantRow(
    id: id ?? this.id,
    ownerId: ownerId.present ? ownerId.value : this.ownerId,
    name: name ?? this.name,
    category: category ?? this.category,
    averagePrice: averagePrice.present ? averagePrice.value : this.averagePrice,
    address: address.present ? address.value : this.address,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    tagsJson: tagsJson ?? this.tagsJson,
    supportedModesJson: supportedModesJson ?? this.supportedModesJson,
    source: source.present ? source.value : this.source,
    sourcePoiId: sourcePoiId.present ? sourcePoiId.value : this.sourcePoiId,
    sourceUpdatedAt: sourceUpdatedAt.present
        ? sourceUpdatedAt.value
        : this.sourceUpdatedAt,
    externalRating: externalRating.present
        ? externalRating.value
        : this.externalRating,
    openingHoursJson: openingHoursJson.present
        ? openingHoursJson.value
        : this.openingHoursJson,
    phone: phone.present ? phone.value : this.phone,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    rawJson: rawJson.present ? rawJson.value : this.rawJson,
    meituanShopId: meituanShopId.present
        ? meituanShopId.value
        : this.meituanShopId,
    meituanDeepLink: meituanDeepLink.present
        ? meituanDeepLink.value
        : this.meituanDeepLink,
    meituanWebUrl: meituanWebUrl.present
        ? meituanWebUrl.value
        : this.meituanWebUrl,
    meituanVerifiedAt: meituanVerifiedAt.present
        ? meituanVerifiedAt.value
        : this.meituanVerifiedAt,
    platformStatus: platformStatus ?? this.platformStatus,
    isBlocked: isBlocked ?? this.isBlocked,
    isLowPriority: isLowPriority ?? this.isLowPriority,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  RestaurantRow copyWithCompanion(RestaurantsCompanion data) {
    return RestaurantRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      averagePrice: data.averagePrice.present
          ? data.averagePrice.value
          : this.averagePrice,
      address: data.address.present ? data.address.value : this.address,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      supportedModesJson: data.supportedModesJson.present
          ? data.supportedModesJson.value
          : this.supportedModesJson,
      source: data.source.present ? data.source.value : this.source,
      sourcePoiId: data.sourcePoiId.present
          ? data.sourcePoiId.value
          : this.sourcePoiId,
      sourceUpdatedAt: data.sourceUpdatedAt.present
          ? data.sourceUpdatedAt.value
          : this.sourceUpdatedAt,
      externalRating: data.externalRating.present
          ? data.externalRating.value
          : this.externalRating,
      openingHoursJson: data.openingHoursJson.present
          ? data.openingHoursJson.value
          : this.openingHoursJson,
      phone: data.phone.present ? data.phone.value : this.phone,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      rawJson: data.rawJson.present ? data.rawJson.value : this.rawJson,
      meituanShopId: data.meituanShopId.present
          ? data.meituanShopId.value
          : this.meituanShopId,
      meituanDeepLink: data.meituanDeepLink.present
          ? data.meituanDeepLink.value
          : this.meituanDeepLink,
      meituanWebUrl: data.meituanWebUrl.present
          ? data.meituanWebUrl.value
          : this.meituanWebUrl,
      meituanVerifiedAt: data.meituanVerifiedAt.present
          ? data.meituanVerifiedAt.value
          : this.meituanVerifiedAt,
      platformStatus: data.platformStatus.present
          ? data.platformStatus.value
          : this.platformStatus,
      isBlocked: data.isBlocked.present ? data.isBlocked.value : this.isBlocked,
      isLowPriority: data.isLowPriority.present
          ? data.isLowPriority.value
          : this.isLowPriority,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RestaurantRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('averagePrice: $averagePrice, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('supportedModesJson: $supportedModesJson, ')
          ..write('source: $source, ')
          ..write('sourcePoiId: $sourcePoiId, ')
          ..write('sourceUpdatedAt: $sourceUpdatedAt, ')
          ..write('externalRating: $externalRating, ')
          ..write('openingHoursJson: $openingHoursJson, ')
          ..write('phone: $phone, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('rawJson: $rawJson, ')
          ..write('meituanShopId: $meituanShopId, ')
          ..write('meituanDeepLink: $meituanDeepLink, ')
          ..write('meituanWebUrl: $meituanWebUrl, ')
          ..write('meituanVerifiedAt: $meituanVerifiedAt, ')
          ..write('platformStatus: $platformStatus, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isLowPriority: $isLowPriority, ')
          ..write('remoteId: $remoteId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    ownerId,
    name,
    category,
    averagePrice,
    address,
    latitude,
    longitude,
    tagsJson,
    supportedModesJson,
    source,
    sourcePoiId,
    sourceUpdatedAt,
    externalRating,
    openingHoursJson,
    phone,
    imageUrl,
    rawJson,
    meituanShopId,
    meituanDeepLink,
    meituanWebUrl,
    meituanVerifiedAt,
    platformStatus,
    isBlocked,
    isLowPriority,
    remoteId,
    syncedAt,
    deletedAt,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RestaurantRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.name == this.name &&
          other.category == this.category &&
          other.averagePrice == this.averagePrice &&
          other.address == this.address &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.tagsJson == this.tagsJson &&
          other.supportedModesJson == this.supportedModesJson &&
          other.source == this.source &&
          other.sourcePoiId == this.sourcePoiId &&
          other.sourceUpdatedAt == this.sourceUpdatedAt &&
          other.externalRating == this.externalRating &&
          other.openingHoursJson == this.openingHoursJson &&
          other.phone == this.phone &&
          other.imageUrl == this.imageUrl &&
          other.rawJson == this.rawJson &&
          other.meituanShopId == this.meituanShopId &&
          other.meituanDeepLink == this.meituanDeepLink &&
          other.meituanWebUrl == this.meituanWebUrl &&
          other.meituanVerifiedAt == this.meituanVerifiedAt &&
          other.platformStatus == this.platformStatus &&
          other.isBlocked == this.isBlocked &&
          other.isLowPriority == this.isLowPriority &&
          other.remoteId == this.remoteId &&
          other.syncedAt == this.syncedAt &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RestaurantsCompanion extends UpdateCompanion<RestaurantRow> {
  final Value<String> id;
  final Value<String?> ownerId;
  final Value<String> name;
  final Value<String> category;
  final Value<int?> averagePrice;
  final Value<String?> address;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> tagsJson;
  final Value<String> supportedModesJson;
  final Value<String?> source;
  final Value<String?> sourcePoiId;
  final Value<DateTime?> sourceUpdatedAt;
  final Value<double?> externalRating;
  final Value<String?> openingHoursJson;
  final Value<String?> phone;
  final Value<String?> imageUrl;
  final Value<String?> rawJson;
  final Value<String?> meituanShopId;
  final Value<String?> meituanDeepLink;
  final Value<String?> meituanWebUrl;
  final Value<DateTime?> meituanVerifiedAt;
  final Value<String> platformStatus;
  final Value<bool> isBlocked;
  final Value<bool> isLowPriority;
  final Value<String?> remoteId;
  final Value<DateTime?> syncedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const RestaurantsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.averagePrice = const Value.absent(),
    this.address = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.supportedModesJson = const Value.absent(),
    this.source = const Value.absent(),
    this.sourcePoiId = const Value.absent(),
    this.sourceUpdatedAt = const Value.absent(),
    this.externalRating = const Value.absent(),
    this.openingHoursJson = const Value.absent(),
    this.phone = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.rawJson = const Value.absent(),
    this.meituanShopId = const Value.absent(),
    this.meituanDeepLink = const Value.absent(),
    this.meituanWebUrl = const Value.absent(),
    this.meituanVerifiedAt = const Value.absent(),
    this.platformStatus = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isLowPriority = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RestaurantsCompanion.insert({
    required String id,
    this.ownerId = const Value.absent(),
    required String name,
    required String category,
    this.averagePrice = const Value.absent(),
    this.address = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.supportedModesJson = const Value.absent(),
    this.source = const Value.absent(),
    this.sourcePoiId = const Value.absent(),
    this.sourceUpdatedAt = const Value.absent(),
    this.externalRating = const Value.absent(),
    this.openingHoursJson = const Value.absent(),
    this.phone = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.rawJson = const Value.absent(),
    this.meituanShopId = const Value.absent(),
    this.meituanDeepLink = const Value.absent(),
    this.meituanWebUrl = const Value.absent(),
    this.meituanVerifiedAt = const Value.absent(),
    this.platformStatus = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isLowPriority = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       category = Value(category),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<RestaurantRow> custom({
    Expression<String>? id,
    Expression<String>? ownerId,
    Expression<String>? name,
    Expression<String>? category,
    Expression<int>? averagePrice,
    Expression<String>? address,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? tagsJson,
    Expression<String>? supportedModesJson,
    Expression<String>? source,
    Expression<String>? sourcePoiId,
    Expression<DateTime>? sourceUpdatedAt,
    Expression<double>? externalRating,
    Expression<String>? openingHoursJson,
    Expression<String>? phone,
    Expression<String>? imageUrl,
    Expression<String>? rawJson,
    Expression<String>? meituanShopId,
    Expression<String>? meituanDeepLink,
    Expression<String>? meituanWebUrl,
    Expression<DateTime>? meituanVerifiedAt,
    Expression<String>? platformStatus,
    Expression<bool>? isBlocked,
    Expression<bool>? isLowPriority,
    Expression<String>? remoteId,
    Expression<DateTime>? syncedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (averagePrice != null) 'average_price': averagePrice,
      if (address != null) 'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (supportedModesJson != null)
        'supported_modes_json': supportedModesJson,
      if (source != null) 'source': source,
      if (sourcePoiId != null) 'source_poi_id': sourcePoiId,
      if (sourceUpdatedAt != null) 'source_updated_at': sourceUpdatedAt,
      if (externalRating != null) 'external_rating': externalRating,
      if (openingHoursJson != null) 'opening_hours_json': openingHoursJson,
      if (phone != null) 'phone': phone,
      if (imageUrl != null) 'image_url': imageUrl,
      if (rawJson != null) 'raw_json': rawJson,
      if (meituanShopId != null) 'meituan_shop_id': meituanShopId,
      if (meituanDeepLink != null) 'meituan_deep_link': meituanDeepLink,
      if (meituanWebUrl != null) 'meituan_web_url': meituanWebUrl,
      if (meituanVerifiedAt != null) 'meituan_verified_at': meituanVerifiedAt,
      if (platformStatus != null) 'platform_status': platformStatus,
      if (isBlocked != null) 'is_blocked': isBlocked,
      if (isLowPriority != null) 'is_low_priority': isLowPriority,
      if (remoteId != null) 'remote_id': remoteId,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RestaurantsCompanion copyWith({
    Value<String>? id,
    Value<String?>? ownerId,
    Value<String>? name,
    Value<String>? category,
    Value<int?>? averagePrice,
    Value<String?>? address,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? tagsJson,
    Value<String>? supportedModesJson,
    Value<String?>? source,
    Value<String?>? sourcePoiId,
    Value<DateTime?>? sourceUpdatedAt,
    Value<double?>? externalRating,
    Value<String?>? openingHoursJson,
    Value<String?>? phone,
    Value<String?>? imageUrl,
    Value<String?>? rawJson,
    Value<String?>? meituanShopId,
    Value<String?>? meituanDeepLink,
    Value<String?>? meituanWebUrl,
    Value<DateTime?>? meituanVerifiedAt,
    Value<String>? platformStatus,
    Value<bool>? isBlocked,
    Value<bool>? isLowPriority,
    Value<String?>? remoteId,
    Value<DateTime?>? syncedAt,
    Value<DateTime?>? deletedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return RestaurantsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      category: category ?? this.category,
      averagePrice: averagePrice ?? this.averagePrice,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      tagsJson: tagsJson ?? this.tagsJson,
      supportedModesJson: supportedModesJson ?? this.supportedModesJson,
      source: source ?? this.source,
      sourcePoiId: sourcePoiId ?? this.sourcePoiId,
      sourceUpdatedAt: sourceUpdatedAt ?? this.sourceUpdatedAt,
      externalRating: externalRating ?? this.externalRating,
      openingHoursJson: openingHoursJson ?? this.openingHoursJson,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
      rawJson: rawJson ?? this.rawJson,
      meituanShopId: meituanShopId ?? this.meituanShopId,
      meituanDeepLink: meituanDeepLink ?? this.meituanDeepLink,
      meituanWebUrl: meituanWebUrl ?? this.meituanWebUrl,
      meituanVerifiedAt: meituanVerifiedAt ?? this.meituanVerifiedAt,
      platformStatus: platformStatus ?? this.platformStatus,
      isBlocked: isBlocked ?? this.isBlocked,
      isLowPriority: isLowPriority ?? this.isLowPriority,
      remoteId: remoteId ?? this.remoteId,
      syncedAt: syncedAt ?? this.syncedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (averagePrice.present) {
      map['average_price'] = Variable<int>(averagePrice.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (supportedModesJson.present) {
      map['supported_modes_json'] = Variable<String>(supportedModesJson.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (sourcePoiId.present) {
      map['source_poi_id'] = Variable<String>(sourcePoiId.value);
    }
    if (sourceUpdatedAt.present) {
      map['source_updated_at'] = Variable<DateTime>(sourceUpdatedAt.value);
    }
    if (externalRating.present) {
      map['external_rating'] = Variable<double>(externalRating.value);
    }
    if (openingHoursJson.present) {
      map['opening_hours_json'] = Variable<String>(openingHoursJson.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (rawJson.present) {
      map['raw_json'] = Variable<String>(rawJson.value);
    }
    if (meituanShopId.present) {
      map['meituan_shop_id'] = Variable<String>(meituanShopId.value);
    }
    if (meituanDeepLink.present) {
      map['meituan_deep_link'] = Variable<String>(meituanDeepLink.value);
    }
    if (meituanWebUrl.present) {
      map['meituan_web_url'] = Variable<String>(meituanWebUrl.value);
    }
    if (meituanVerifiedAt.present) {
      map['meituan_verified_at'] = Variable<DateTime>(meituanVerifiedAt.value);
    }
    if (platformStatus.present) {
      map['platform_status'] = Variable<String>(platformStatus.value);
    }
    if (isBlocked.present) {
      map['is_blocked'] = Variable<bool>(isBlocked.value);
    }
    if (isLowPriority.present) {
      map['is_low_priority'] = Variable<bool>(isLowPriority.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RestaurantsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('averagePrice: $averagePrice, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('supportedModesJson: $supportedModesJson, ')
          ..write('source: $source, ')
          ..write('sourcePoiId: $sourcePoiId, ')
          ..write('sourceUpdatedAt: $sourceUpdatedAt, ')
          ..write('externalRating: $externalRating, ')
          ..write('openingHoursJson: $openingHoursJson, ')
          ..write('phone: $phone, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('rawJson: $rawJson, ')
          ..write('meituanShopId: $meituanShopId, ')
          ..write('meituanDeepLink: $meituanDeepLink, ')
          ..write('meituanWebUrl: $meituanWebUrl, ')
          ..write('meituanVerifiedAt: $meituanVerifiedAt, ')
          ..write('platformStatus: $platformStatus, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isLowPriority: $isLowPriority, ')
          ..write('remoteId: $remoteId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodItemsTable extends FoodItems
    with TableInfo<$FoodItemsTable, FoodItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restaurantIdMeta = const VerificationMeta(
    'restaurantId',
  );
  @override
  late final GeneratedColumn<String> restaurantId = GeneratedColumn<String>(
    'restaurant_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES restaurants (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _restrictionTagsJsonMeta =
      const VerificationMeta('restrictionTagsJson');
  @override
  late final GeneratedColumn<String> restrictionTagsJson =
      GeneratedColumn<String>(
        'restriction_tags_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _averageRatingMeta = const VerificationMeta(
    'averageRating',
  );
  @override
  late final GeneratedColumn<double> averageRating = GeneratedColumn<double>(
    'average_rating',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(3.5),
  );
  static const VerificationMeta _isBlockedMeta = const VerificationMeta(
    'isBlocked',
  );
  @override
  late final GeneratedColumn<bool> isBlocked = GeneratedColumn<bool>(
    'is_blocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_blocked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isLowPriorityMeta = const VerificationMeta(
    'isLowPriority',
  );
  @override
  late final GeneratedColumn<bool> isLowPriority = GeneratedColumn<bool>(
    'is_low_priority',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_low_priority" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    restaurantId,
    name,
    price,
    tagsJson,
    restrictionTagsJson,
    averageRating,
    isBlocked,
    isLowPriority,
    imageUrl,
    remoteId,
    syncedAt,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    }
    if (data.containsKey('restaurant_id')) {
      context.handle(
        _restaurantIdMeta,
        restaurantId.isAcceptableOrUnknown(
          data['restaurant_id']!,
          _restaurantIdMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('restriction_tags_json')) {
      context.handle(
        _restrictionTagsJsonMeta,
        restrictionTagsJson.isAcceptableOrUnknown(
          data['restriction_tags_json']!,
          _restrictionTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('average_rating')) {
      context.handle(
        _averageRatingMeta,
        averageRating.isAcceptableOrUnknown(
          data['average_rating']!,
          _averageRatingMeta,
        ),
      );
    }
    if (data.containsKey('is_blocked')) {
      context.handle(
        _isBlockedMeta,
        isBlocked.isAcceptableOrUnknown(data['is_blocked']!, _isBlockedMeta),
      );
    }
    if (data.containsKey('is_low_priority')) {
      context.handle(
        _isLowPriorityMeta,
        isLowPriority.isAcceptableOrUnknown(
          data['is_low_priority']!,
          _isLowPriorityMeta,
        ),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      ),
      restaurantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      restrictionTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restriction_tags_json'],
      )!,
      averageRating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_rating'],
      )!,
      isBlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blocked'],
      )!,
      isLowPriority: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_low_priority'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FoodItemsTable createAlias(String alias) {
    return $FoodItemsTable(attachedDatabase, alias);
  }
}

class FoodItemRow extends DataClass implements Insertable<FoodItemRow> {
  final String id;
  final String? ownerId;
  final String? restaurantId;
  final String name;
  final int price;
  final String tagsJson;
  final String restrictionTagsJson;
  final double averageRating;
  final bool isBlocked;
  final bool isLowPriority;
  final String? imageUrl;
  final String? remoteId;
  final DateTime? syncedAt;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const FoodItemRow({
    required this.id,
    this.ownerId,
    this.restaurantId,
    required this.name,
    required this.price,
    required this.tagsJson,
    required this.restrictionTagsJson,
    required this.averageRating,
    required this.isBlocked,
    required this.isLowPriority,
    this.imageUrl,
    this.remoteId,
    this.syncedAt,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || ownerId != null) {
      map['owner_id'] = Variable<String>(ownerId);
    }
    if (!nullToAbsent || restaurantId != null) {
      map['restaurant_id'] = Variable<String>(restaurantId);
    }
    map['name'] = Variable<String>(name);
    map['price'] = Variable<int>(price);
    map['tags_json'] = Variable<String>(tagsJson);
    map['restriction_tags_json'] = Variable<String>(restrictionTagsJson);
    map['average_rating'] = Variable<double>(averageRating);
    map['is_blocked'] = Variable<bool>(isBlocked);
    map['is_low_priority'] = Variable<bool>(isLowPriority);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FoodItemsCompanion toCompanion(bool nullToAbsent) {
    return FoodItemsCompanion(
      id: Value(id),
      ownerId: ownerId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerId),
      restaurantId: restaurantId == null && nullToAbsent
          ? const Value.absent()
          : Value(restaurantId),
      name: Value(name),
      price: Value(price),
      tagsJson: Value(tagsJson),
      restrictionTagsJson: Value(restrictionTagsJson),
      averageRating: Value(averageRating),
      isBlocked: Value(isBlocked),
      isLowPriority: Value(isLowPriority),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FoodItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodItemRow(
      id: serializer.fromJson<String>(json['id']),
      ownerId: serializer.fromJson<String?>(json['ownerId']),
      restaurantId: serializer.fromJson<String?>(json['restaurantId']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<int>(json['price']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      restrictionTagsJson: serializer.fromJson<String>(
        json['restrictionTagsJson'],
      ),
      averageRating: serializer.fromJson<double>(json['averageRating']),
      isBlocked: serializer.fromJson<bool>(json['isBlocked']),
      isLowPriority: serializer.fromJson<bool>(json['isLowPriority']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerId': serializer.toJson<String?>(ownerId),
      'restaurantId': serializer.toJson<String?>(restaurantId),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<int>(price),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'restrictionTagsJson': serializer.toJson<String>(restrictionTagsJson),
      'averageRating': serializer.toJson<double>(averageRating),
      'isBlocked': serializer.toJson<bool>(isBlocked),
      'isLowPriority': serializer.toJson<bool>(isLowPriority),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'remoteId': serializer.toJson<String?>(remoteId),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FoodItemRow copyWith({
    String? id,
    Value<String?> ownerId = const Value.absent(),
    Value<String?> restaurantId = const Value.absent(),
    String? name,
    int? price,
    String? tagsJson,
    String? restrictionTagsJson,
    double? averageRating,
    bool? isBlocked,
    bool? isLowPriority,
    Value<String?> imageUrl = const Value.absent(),
    Value<String?> remoteId = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => FoodItemRow(
    id: id ?? this.id,
    ownerId: ownerId.present ? ownerId.value : this.ownerId,
    restaurantId: restaurantId.present ? restaurantId.value : this.restaurantId,
    name: name ?? this.name,
    price: price ?? this.price,
    tagsJson: tagsJson ?? this.tagsJson,
    restrictionTagsJson: restrictionTagsJson ?? this.restrictionTagsJson,
    averageRating: averageRating ?? this.averageRating,
    isBlocked: isBlocked ?? this.isBlocked,
    isLowPriority: isLowPriority ?? this.isLowPriority,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FoodItemRow copyWithCompanion(FoodItemsCompanion data) {
    return FoodItemRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      restaurantId: data.restaurantId.present
          ? data.restaurantId.value
          : this.restaurantId,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      restrictionTagsJson: data.restrictionTagsJson.present
          ? data.restrictionTagsJson.value
          : this.restrictionTagsJson,
      averageRating: data.averageRating.present
          ? data.averageRating.value
          : this.averageRating,
      isBlocked: data.isBlocked.present ? data.isBlocked.value : this.isBlocked,
      isLowPriority: data.isLowPriority.present
          ? data.isLowPriority.value
          : this.isLowPriority,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodItemRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('restrictionTagsJson: $restrictionTagsJson, ')
          ..write('averageRating: $averageRating, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isLowPriority: $isLowPriority, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('remoteId: $remoteId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerId,
    restaurantId,
    name,
    price,
    tagsJson,
    restrictionTagsJson,
    averageRating,
    isBlocked,
    isLowPriority,
    imageUrl,
    remoteId,
    syncedAt,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodItemRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.restaurantId == this.restaurantId &&
          other.name == this.name &&
          other.price == this.price &&
          other.tagsJson == this.tagsJson &&
          other.restrictionTagsJson == this.restrictionTagsJson &&
          other.averageRating == this.averageRating &&
          other.isBlocked == this.isBlocked &&
          other.isLowPriority == this.isLowPriority &&
          other.imageUrl == this.imageUrl &&
          other.remoteId == this.remoteId &&
          other.syncedAt == this.syncedAt &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FoodItemsCompanion extends UpdateCompanion<FoodItemRow> {
  final Value<String> id;
  final Value<String?> ownerId;
  final Value<String?> restaurantId;
  final Value<String> name;
  final Value<int> price;
  final Value<String> tagsJson;
  final Value<String> restrictionTagsJson;
  final Value<double> averageRating;
  final Value<bool> isBlocked;
  final Value<bool> isLowPriority;
  final Value<String?> imageUrl;
  final Value<String?> remoteId;
  final Value<DateTime?> syncedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const FoodItemsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.restaurantId = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.restrictionTagsJson = const Value.absent(),
    this.averageRating = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isLowPriority = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodItemsCompanion.insert({
    required String id,
    this.ownerId = const Value.absent(),
    this.restaurantId = const Value.absent(),
    required String name,
    required int price,
    this.tagsJson = const Value.absent(),
    this.restrictionTagsJson = const Value.absent(),
    this.averageRating = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isLowPriority = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       price = Value(price),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FoodItemRow> custom({
    Expression<String>? id,
    Expression<String>? ownerId,
    Expression<String>? restaurantId,
    Expression<String>? name,
    Expression<int>? price,
    Expression<String>? tagsJson,
    Expression<String>? restrictionTagsJson,
    Expression<double>? averageRating,
    Expression<bool>? isBlocked,
    Expression<bool>? isLowPriority,
    Expression<String>? imageUrl,
    Expression<String>? remoteId,
    Expression<DateTime>? syncedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (restaurantId != null) 'restaurant_id': restaurantId,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (restrictionTagsJson != null)
        'restriction_tags_json': restrictionTagsJson,
      if (averageRating != null) 'average_rating': averageRating,
      if (isBlocked != null) 'is_blocked': isBlocked,
      if (isLowPriority != null) 'is_low_priority': isLowPriority,
      if (imageUrl != null) 'image_url': imageUrl,
      if (remoteId != null) 'remote_id': remoteId,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodItemsCompanion copyWith({
    Value<String>? id,
    Value<String?>? ownerId,
    Value<String?>? restaurantId,
    Value<String>? name,
    Value<int>? price,
    Value<String>? tagsJson,
    Value<String>? restrictionTagsJson,
    Value<double>? averageRating,
    Value<bool>? isBlocked,
    Value<bool>? isLowPriority,
    Value<String?>? imageUrl,
    Value<String?>? remoteId,
    Value<DateTime?>? syncedAt,
    Value<DateTime?>? deletedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return FoodItemsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      restaurantId: restaurantId ?? this.restaurantId,
      name: name ?? this.name,
      price: price ?? this.price,
      tagsJson: tagsJson ?? this.tagsJson,
      restrictionTagsJson: restrictionTagsJson ?? this.restrictionTagsJson,
      averageRating: averageRating ?? this.averageRating,
      isBlocked: isBlocked ?? this.isBlocked,
      isLowPriority: isLowPriority ?? this.isLowPriority,
      imageUrl: imageUrl ?? this.imageUrl,
      remoteId: remoteId ?? this.remoteId,
      syncedAt: syncedAt ?? this.syncedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (restaurantId.present) {
      map['restaurant_id'] = Variable<String>(restaurantId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (restrictionTagsJson.present) {
      map['restriction_tags_json'] = Variable<String>(
        restrictionTagsJson.value,
      );
    }
    if (averageRating.present) {
      map['average_rating'] = Variable<double>(averageRating.value);
    }
    if (isBlocked.present) {
      map['is_blocked'] = Variable<bool>(isBlocked.value);
    }
    if (isLowPriority.present) {
      map['is_low_priority'] = Variable<bool>(isLowPriority.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodItemsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('restrictionTagsJson: $restrictionTagsJson, ')
          ..write('averageRating: $averageRating, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isLowPriority: $isLowPriority, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('remoteId: $remoteId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealRecordsTable extends MealRecords
    with TableInfo<$MealRecordsTable, MealRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restaurantIdMeta = const VerificationMeta(
    'restaurantId',
  );
  @override
  late final GeneratedColumn<String> restaurantId = GeneratedColumn<String>(
    'restaurant_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES restaurants (id)',
    ),
  );
  static const VerificationMeta _foodItemIdMeta = const VerificationMeta(
    'foodItemId',
  );
  @override
  late final GeneratedColumn<String> foodItemId = GeneratedColumn<String>(
    'food_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES food_items (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealTimeMeta = const VerificationMeta(
    'mealTime',
  );
  @override
  late final GeneratedColumn<DateTime> mealTime = GeneratedColumn<DateTime>(
    'meal_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealTypeMeta = const VerificationMeta(
    'mealType',
  );
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
    'meal_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualCostMeta = const VerificationMeta(
    'actualCost',
  );
  @override
  late final GeneratedColumn<int> actualCost = GeneratedColumn<int>(
    'actual_cost',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<String> mood = GeneratedColumn<String>(
    'mood',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherMeta = const VerificationMeta(
    'weather',
  );
  @override
  late final GeneratedColumn<String> weather = GeneratedColumn<String>(
    'weather',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _regretMeta = const VerificationMeta('regret');
  @override
  late final GeneratedColumn<bool> regret = GeneratedColumn<bool>(
    'regret',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("regret" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _willingAgainMeta = const VerificationMeta(
    'willingAgain',
  );
  @override
  late final GeneratedColumn<bool> willingAgain = GeneratedColumn<bool>(
    'willing_again',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("willing_again" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _priceFeelingMeta = const VerificationMeta(
    'priceFeeling',
  );
  @override
  late final GeneratedColumn<String> priceFeeling = GeneratedColumn<String>(
    'price_feeling',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tasteFeelingMeta = const VerificationMeta(
    'tasteFeeling',
  );
  @override
  late final GeneratedColumn<String> tasteFeeling = GeneratedColumn<String>(
    'taste_feeling',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    restaurantId,
    foodItemId,
    title,
    mealTime,
    mealType,
    actualCost,
    rating,
    mood,
    weather,
    note,
    regret,
    willingAgain,
    priceFeeling,
    tasteFeeling,
    remoteId,
    syncedAt,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    }
    if (data.containsKey('restaurant_id')) {
      context.handle(
        _restaurantIdMeta,
        restaurantId.isAcceptableOrUnknown(
          data['restaurant_id']!,
          _restaurantIdMeta,
        ),
      );
    }
    if (data.containsKey('food_item_id')) {
      context.handle(
        _foodItemIdMeta,
        foodItemId.isAcceptableOrUnknown(
          data['food_item_id']!,
          _foodItemIdMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('meal_time')) {
      context.handle(
        _mealTimeMeta,
        mealTime.isAcceptableOrUnknown(data['meal_time']!, _mealTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTimeMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('actual_cost')) {
      context.handle(
        _actualCostMeta,
        actualCost.isAcceptableOrUnknown(data['actual_cost']!, _actualCostMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    }
    if (data.containsKey('weather')) {
      context.handle(
        _weatherMeta,
        weather.isAcceptableOrUnknown(data['weather']!, _weatherMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('regret')) {
      context.handle(
        _regretMeta,
        regret.isAcceptableOrUnknown(data['regret']!, _regretMeta),
      );
    }
    if (data.containsKey('willing_again')) {
      context.handle(
        _willingAgainMeta,
        willingAgain.isAcceptableOrUnknown(
          data['willing_again']!,
          _willingAgainMeta,
        ),
      );
    }
    if (data.containsKey('price_feeling')) {
      context.handle(
        _priceFeelingMeta,
        priceFeeling.isAcceptableOrUnknown(
          data['price_feeling']!,
          _priceFeelingMeta,
        ),
      );
    }
    if (data.containsKey('taste_feeling')) {
      context.handle(
        _tasteFeelingMeta,
        tasteFeeling.isAcceptableOrUnknown(
          data['taste_feeling']!,
          _tasteFeelingMeta,
        ),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      ),
      restaurantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_id'],
      ),
      foodItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_item_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      mealTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}meal_time'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      actualCost: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_cost'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood'],
      ),
      weather: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weather'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      regret: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}regret'],
      )!,
      willingAgain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}willing_again'],
      )!,
      priceFeeling: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price_feeling'],
      ),
      tasteFeeling: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}taste_feeling'],
      ),
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MealRecordsTable createAlias(String alias) {
    return $MealRecordsTable(attachedDatabase, alias);
  }
}

class MealRecordRow extends DataClass implements Insertable<MealRecordRow> {
  final String id;
  final String? ownerId;
  final String? restaurantId;
  final String? foodItemId;
  final String title;
  final DateTime mealTime;
  final String mealType;
  final int? actualCost;
  final double? rating;
  final String? mood;
  final String? weather;
  final String? note;
  final bool regret;
  final bool willingAgain;
  final String? priceFeeling;
  final String? tasteFeeling;
  final String? remoteId;
  final DateTime? syncedAt;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MealRecordRow({
    required this.id,
    this.ownerId,
    this.restaurantId,
    this.foodItemId,
    required this.title,
    required this.mealTime,
    required this.mealType,
    this.actualCost,
    this.rating,
    this.mood,
    this.weather,
    this.note,
    required this.regret,
    required this.willingAgain,
    this.priceFeeling,
    this.tasteFeeling,
    this.remoteId,
    this.syncedAt,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || ownerId != null) {
      map['owner_id'] = Variable<String>(ownerId);
    }
    if (!nullToAbsent || restaurantId != null) {
      map['restaurant_id'] = Variable<String>(restaurantId);
    }
    if (!nullToAbsent || foodItemId != null) {
      map['food_item_id'] = Variable<String>(foodItemId);
    }
    map['title'] = Variable<String>(title);
    map['meal_time'] = Variable<DateTime>(mealTime);
    map['meal_type'] = Variable<String>(mealType);
    if (!nullToAbsent || actualCost != null) {
      map['actual_cost'] = Variable<int>(actualCost);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    if (!nullToAbsent || mood != null) {
      map['mood'] = Variable<String>(mood);
    }
    if (!nullToAbsent || weather != null) {
      map['weather'] = Variable<String>(weather);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['regret'] = Variable<bool>(regret);
    map['willing_again'] = Variable<bool>(willingAgain);
    if (!nullToAbsent || priceFeeling != null) {
      map['price_feeling'] = Variable<String>(priceFeeling);
    }
    if (!nullToAbsent || tasteFeeling != null) {
      map['taste_feeling'] = Variable<String>(tasteFeeling);
    }
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MealRecordsCompanion toCompanion(bool nullToAbsent) {
    return MealRecordsCompanion(
      id: Value(id),
      ownerId: ownerId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerId),
      restaurantId: restaurantId == null && nullToAbsent
          ? const Value.absent()
          : Value(restaurantId),
      foodItemId: foodItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodItemId),
      title: Value(title),
      mealTime: Value(mealTime),
      mealType: Value(mealType),
      actualCost: actualCost == null && nullToAbsent
          ? const Value.absent()
          : Value(actualCost),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      mood: mood == null && nullToAbsent ? const Value.absent() : Value(mood),
      weather: weather == null && nullToAbsent
          ? const Value.absent()
          : Value(weather),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      regret: Value(regret),
      willingAgain: Value(willingAgain),
      priceFeeling: priceFeeling == null && nullToAbsent
          ? const Value.absent()
          : Value(priceFeeling),
      tasteFeeling: tasteFeeling == null && nullToAbsent
          ? const Value.absent()
          : Value(tasteFeeling),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MealRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRecordRow(
      id: serializer.fromJson<String>(json['id']),
      ownerId: serializer.fromJson<String?>(json['ownerId']),
      restaurantId: serializer.fromJson<String?>(json['restaurantId']),
      foodItemId: serializer.fromJson<String?>(json['foodItemId']),
      title: serializer.fromJson<String>(json['title']),
      mealTime: serializer.fromJson<DateTime>(json['mealTime']),
      mealType: serializer.fromJson<String>(json['mealType']),
      actualCost: serializer.fromJson<int?>(json['actualCost']),
      rating: serializer.fromJson<double?>(json['rating']),
      mood: serializer.fromJson<String?>(json['mood']),
      weather: serializer.fromJson<String?>(json['weather']),
      note: serializer.fromJson<String?>(json['note']),
      regret: serializer.fromJson<bool>(json['regret']),
      willingAgain: serializer.fromJson<bool>(json['willingAgain']),
      priceFeeling: serializer.fromJson<String?>(json['priceFeeling']),
      tasteFeeling: serializer.fromJson<String?>(json['tasteFeeling']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerId': serializer.toJson<String?>(ownerId),
      'restaurantId': serializer.toJson<String?>(restaurantId),
      'foodItemId': serializer.toJson<String?>(foodItemId),
      'title': serializer.toJson<String>(title),
      'mealTime': serializer.toJson<DateTime>(mealTime),
      'mealType': serializer.toJson<String>(mealType),
      'actualCost': serializer.toJson<int?>(actualCost),
      'rating': serializer.toJson<double?>(rating),
      'mood': serializer.toJson<String?>(mood),
      'weather': serializer.toJson<String?>(weather),
      'note': serializer.toJson<String?>(note),
      'regret': serializer.toJson<bool>(regret),
      'willingAgain': serializer.toJson<bool>(willingAgain),
      'priceFeeling': serializer.toJson<String?>(priceFeeling),
      'tasteFeeling': serializer.toJson<String?>(tasteFeeling),
      'remoteId': serializer.toJson<String?>(remoteId),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MealRecordRow copyWith({
    String? id,
    Value<String?> ownerId = const Value.absent(),
    Value<String?> restaurantId = const Value.absent(),
    Value<String?> foodItemId = const Value.absent(),
    String? title,
    DateTime? mealTime,
    String? mealType,
    Value<int?> actualCost = const Value.absent(),
    Value<double?> rating = const Value.absent(),
    Value<String?> mood = const Value.absent(),
    Value<String?> weather = const Value.absent(),
    Value<String?> note = const Value.absent(),
    bool? regret,
    bool? willingAgain,
    Value<String?> priceFeeling = const Value.absent(),
    Value<String?> tasteFeeling = const Value.absent(),
    Value<String?> remoteId = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MealRecordRow(
    id: id ?? this.id,
    ownerId: ownerId.present ? ownerId.value : this.ownerId,
    restaurantId: restaurantId.present ? restaurantId.value : this.restaurantId,
    foodItemId: foodItemId.present ? foodItemId.value : this.foodItemId,
    title: title ?? this.title,
    mealTime: mealTime ?? this.mealTime,
    mealType: mealType ?? this.mealType,
    actualCost: actualCost.present ? actualCost.value : this.actualCost,
    rating: rating.present ? rating.value : this.rating,
    mood: mood.present ? mood.value : this.mood,
    weather: weather.present ? weather.value : this.weather,
    note: note.present ? note.value : this.note,
    regret: regret ?? this.regret,
    willingAgain: willingAgain ?? this.willingAgain,
    priceFeeling: priceFeeling.present ? priceFeeling.value : this.priceFeeling,
    tasteFeeling: tasteFeeling.present ? tasteFeeling.value : this.tasteFeeling,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MealRecordRow copyWithCompanion(MealRecordsCompanion data) {
    return MealRecordRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      restaurantId: data.restaurantId.present
          ? data.restaurantId.value
          : this.restaurantId,
      foodItemId: data.foodItemId.present
          ? data.foodItemId.value
          : this.foodItemId,
      title: data.title.present ? data.title.value : this.title,
      mealTime: data.mealTime.present ? data.mealTime.value : this.mealTime,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      actualCost: data.actualCost.present
          ? data.actualCost.value
          : this.actualCost,
      rating: data.rating.present ? data.rating.value : this.rating,
      mood: data.mood.present ? data.mood.value : this.mood,
      weather: data.weather.present ? data.weather.value : this.weather,
      note: data.note.present ? data.note.value : this.note,
      regret: data.regret.present ? data.regret.value : this.regret,
      willingAgain: data.willingAgain.present
          ? data.willingAgain.value
          : this.willingAgain,
      priceFeeling: data.priceFeeling.present
          ? data.priceFeeling.value
          : this.priceFeeling,
      tasteFeeling: data.tasteFeeling.present
          ? data.tasteFeeling.value
          : this.tasteFeeling,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRecordRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('foodItemId: $foodItemId, ')
          ..write('title: $title, ')
          ..write('mealTime: $mealTime, ')
          ..write('mealType: $mealType, ')
          ..write('actualCost: $actualCost, ')
          ..write('rating: $rating, ')
          ..write('mood: $mood, ')
          ..write('weather: $weather, ')
          ..write('note: $note, ')
          ..write('regret: $regret, ')
          ..write('willingAgain: $willingAgain, ')
          ..write('priceFeeling: $priceFeeling, ')
          ..write('tasteFeeling: $tasteFeeling, ')
          ..write('remoteId: $remoteId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    ownerId,
    restaurantId,
    foodItemId,
    title,
    mealTime,
    mealType,
    actualCost,
    rating,
    mood,
    weather,
    note,
    regret,
    willingAgain,
    priceFeeling,
    tasteFeeling,
    remoteId,
    syncedAt,
    deletedAt,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRecordRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.restaurantId == this.restaurantId &&
          other.foodItemId == this.foodItemId &&
          other.title == this.title &&
          other.mealTime == this.mealTime &&
          other.mealType == this.mealType &&
          other.actualCost == this.actualCost &&
          other.rating == this.rating &&
          other.mood == this.mood &&
          other.weather == this.weather &&
          other.note == this.note &&
          other.regret == this.regret &&
          other.willingAgain == this.willingAgain &&
          other.priceFeeling == this.priceFeeling &&
          other.tasteFeeling == this.tasteFeeling &&
          other.remoteId == this.remoteId &&
          other.syncedAt == this.syncedAt &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MealRecordsCompanion extends UpdateCompanion<MealRecordRow> {
  final Value<String> id;
  final Value<String?> ownerId;
  final Value<String?> restaurantId;
  final Value<String?> foodItemId;
  final Value<String> title;
  final Value<DateTime> mealTime;
  final Value<String> mealType;
  final Value<int?> actualCost;
  final Value<double?> rating;
  final Value<String?> mood;
  final Value<String?> weather;
  final Value<String?> note;
  final Value<bool> regret;
  final Value<bool> willingAgain;
  final Value<String?> priceFeeling;
  final Value<String?> tasteFeeling;
  final Value<String?> remoteId;
  final Value<DateTime?> syncedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MealRecordsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.restaurantId = const Value.absent(),
    this.foodItemId = const Value.absent(),
    this.title = const Value.absent(),
    this.mealTime = const Value.absent(),
    this.mealType = const Value.absent(),
    this.actualCost = const Value.absent(),
    this.rating = const Value.absent(),
    this.mood = const Value.absent(),
    this.weather = const Value.absent(),
    this.note = const Value.absent(),
    this.regret = const Value.absent(),
    this.willingAgain = const Value.absent(),
    this.priceFeeling = const Value.absent(),
    this.tasteFeeling = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealRecordsCompanion.insert({
    required String id,
    this.ownerId = const Value.absent(),
    this.restaurantId = const Value.absent(),
    this.foodItemId = const Value.absent(),
    required String title,
    required DateTime mealTime,
    required String mealType,
    this.actualCost = const Value.absent(),
    this.rating = const Value.absent(),
    this.mood = const Value.absent(),
    this.weather = const Value.absent(),
    this.note = const Value.absent(),
    this.regret = const Value.absent(),
    this.willingAgain = const Value.absent(),
    this.priceFeeling = const Value.absent(),
    this.tasteFeeling = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       mealTime = Value(mealTime),
       mealType = Value(mealType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MealRecordRow> custom({
    Expression<String>? id,
    Expression<String>? ownerId,
    Expression<String>? restaurantId,
    Expression<String>? foodItemId,
    Expression<String>? title,
    Expression<DateTime>? mealTime,
    Expression<String>? mealType,
    Expression<int>? actualCost,
    Expression<double>? rating,
    Expression<String>? mood,
    Expression<String>? weather,
    Expression<String>? note,
    Expression<bool>? regret,
    Expression<bool>? willingAgain,
    Expression<String>? priceFeeling,
    Expression<String>? tasteFeeling,
    Expression<String>? remoteId,
    Expression<DateTime>? syncedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (restaurantId != null) 'restaurant_id': restaurantId,
      if (foodItemId != null) 'food_item_id': foodItemId,
      if (title != null) 'title': title,
      if (mealTime != null) 'meal_time': mealTime,
      if (mealType != null) 'meal_type': mealType,
      if (actualCost != null) 'actual_cost': actualCost,
      if (rating != null) 'rating': rating,
      if (mood != null) 'mood': mood,
      if (weather != null) 'weather': weather,
      if (note != null) 'note': note,
      if (regret != null) 'regret': regret,
      if (willingAgain != null) 'willing_again': willingAgain,
      if (priceFeeling != null) 'price_feeling': priceFeeling,
      if (tasteFeeling != null) 'taste_feeling': tasteFeeling,
      if (remoteId != null) 'remote_id': remoteId,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealRecordsCompanion copyWith({
    Value<String>? id,
    Value<String?>? ownerId,
    Value<String?>? restaurantId,
    Value<String?>? foodItemId,
    Value<String>? title,
    Value<DateTime>? mealTime,
    Value<String>? mealType,
    Value<int?>? actualCost,
    Value<double?>? rating,
    Value<String?>? mood,
    Value<String?>? weather,
    Value<String?>? note,
    Value<bool>? regret,
    Value<bool>? willingAgain,
    Value<String?>? priceFeeling,
    Value<String?>? tasteFeeling,
    Value<String?>? remoteId,
    Value<DateTime?>? syncedAt,
    Value<DateTime?>? deletedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MealRecordsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      restaurantId: restaurantId ?? this.restaurantId,
      foodItemId: foodItemId ?? this.foodItemId,
      title: title ?? this.title,
      mealTime: mealTime ?? this.mealTime,
      mealType: mealType ?? this.mealType,
      actualCost: actualCost ?? this.actualCost,
      rating: rating ?? this.rating,
      mood: mood ?? this.mood,
      weather: weather ?? this.weather,
      note: note ?? this.note,
      regret: regret ?? this.regret,
      willingAgain: willingAgain ?? this.willingAgain,
      priceFeeling: priceFeeling ?? this.priceFeeling,
      tasteFeeling: tasteFeeling ?? this.tasteFeeling,
      remoteId: remoteId ?? this.remoteId,
      syncedAt: syncedAt ?? this.syncedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (restaurantId.present) {
      map['restaurant_id'] = Variable<String>(restaurantId.value);
    }
    if (foodItemId.present) {
      map['food_item_id'] = Variable<String>(foodItemId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (mealTime.present) {
      map['meal_time'] = Variable<DateTime>(mealTime.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (actualCost.present) {
      map['actual_cost'] = Variable<int>(actualCost.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (mood.present) {
      map['mood'] = Variable<String>(mood.value);
    }
    if (weather.present) {
      map['weather'] = Variable<String>(weather.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (regret.present) {
      map['regret'] = Variable<bool>(regret.value);
    }
    if (willingAgain.present) {
      map['willing_again'] = Variable<bool>(willingAgain.value);
    }
    if (priceFeeling.present) {
      map['price_feeling'] = Variable<String>(priceFeeling.value);
    }
    if (tasteFeeling.present) {
      map['taste_feeling'] = Variable<String>(tasteFeeling.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealRecordsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('foodItemId: $foodItemId, ')
          ..write('title: $title, ')
          ..write('mealTime: $mealTime, ')
          ..write('mealType: $mealType, ')
          ..write('actualCost: $actualCost, ')
          ..write('rating: $rating, ')
          ..write('mood: $mood, ')
          ..write('weather: $weather, ')
          ..write('note: $note, ')
          ..write('regret: $regret, ')
          ..write('willingAgain: $willingAgain, ')
          ..write('priceFeeling: $priceFeeling, ')
          ..write('tasteFeeling: $tasteFeeling, ')
          ..write('remoteId: $remoteId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserPreferencesTable extends UserPreferences
    with TableInfo<$UserPreferencesTable, UserPreferenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultBudgetMeta = const VerificationMeta(
    'defaultBudget',
  );
  @override
  late final GeneratedColumn<int> defaultBudget = GeneratedColumn<int>(
    'default_budget',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultDistanceKmMeta = const VerificationMeta(
    'defaultDistanceKm',
  );
  @override
  late final GeneratedColumn<double> defaultDistanceKm =
      GeneratedColumn<double>(
        'default_distance_km',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _defaultMealModeMeta = const VerificationMeta(
    'defaultMealMode',
  );
  @override
  late final GeneratedColumn<String> defaultMealMode = GeneratedColumn<String>(
    'default_meal_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('都可以'),
  );
  static const VerificationMeta _restrictionsJsonMeta = const VerificationMeta(
    'restrictionsJson',
  );
  @override
  late final GeneratedColumn<String> restrictionsJson = GeneratedColumn<String>(
    'restrictions_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _tagWeightsJsonMeta = const VerificationMeta(
    'tagWeightsJson',
  );
  @override
  late final GeneratedColumn<String> tagWeightsJson = GeneratedColumn<String>(
    'tag_weights_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _customTagsJsonMeta = const VerificationMeta(
    'customTagsJson',
  );
  @override
  late final GeneratedColumn<String> customTagsJson = GeneratedColumn<String>(
    'custom_tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _aiEnabledMeta = const VerificationMeta(
    'aiEnabled',
  );
  @override
  late final GeneratedColumn<bool> aiEnabled = GeneratedColumn<bool>(
    'ai_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ai_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _cloudSyncEnabledMeta = const VerificationMeta(
    'cloudSyncEnabled',
  );
  @override
  late final GeneratedColumn<bool> cloudSyncEnabled = GeneratedColumn<bool>(
    'cloud_sync_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cloud_sync_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _supabaseUrlMeta = const VerificationMeta(
    'supabaseUrl',
  );
  @override
  late final GeneratedColumn<String> supabaseUrl = GeneratedColumn<String>(
    'supabase_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supabaseAnonKeyMeta = const VerificationMeta(
    'supabaseAnonKey',
  );
  @override
  late final GeneratedColumn<String> supabaseAnonKey = GeneratedColumn<String>(
    'supabase_anon_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncScopeMeta = const VerificationMeta(
    'syncScope',
  );
  @override
  late final GeneratedColumn<String> syncScope = GeneratedColumn<String>(
    'sync_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('all'),
  );
  static const VerificationMeta _syncConflictStrategyMeta =
      const VerificationMeta('syncConflictStrategy');
  @override
  late final GeneratedColumn<String> syncConflictStrategy =
      GeneratedColumn<String>(
        'sync_conflict_strategy',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('updatedAtWins'),
      );
  static const VerificationMeta _cloudConnectionStateMeta =
      const VerificationMeta('cloudConnectionState');
  @override
  late final GeneratedColumn<String> cloudConnectionState =
      GeneratedColumn<String>(
        'cloud_connection_state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('notConfigured'),
      );
  static const VerificationMeta _cloudUserIdMeta = const VerificationMeta(
    'cloudUserId',
  );
  @override
  late final GeneratedColumn<String> cloudUserId = GeneratedColumn<String>(
    'cloud_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localDeviceIdMeta = const VerificationMeta(
    'localDeviceId',
  );
  @override
  late final GeneratedColumn<String> localDeviceId = GeneratedColumn<String>(
    'local_device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authEmailMeta = const VerificationMeta(
    'authEmail',
  );
  @override
  late final GeneratedColumn<String> authEmail = GeneratedColumn<String>(
    'auth_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authIdentityKindMeta = const VerificationMeta(
    'authIdentityKind',
  );
  @override
  late final GeneratedColumn<String> authIdentityKind = GeneratedColumn<String>(
    'auth_identity_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncErrorMeta = const VerificationMeta(
    'lastSyncError',
  );
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
    'last_sync_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherApiKeyMeta = const VerificationMeta(
    'weatherApiKey',
  );
  @override
  late final GeneratedColumn<String> weatherApiKey = GeneratedColumn<String>(
    'weather_api_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastLatitudeMeta = const VerificationMeta(
    'lastLatitude',
  );
  @override
  late final GeneratedColumn<double> lastLatitude = GeneratedColumn<double>(
    'last_latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastLongitudeMeta = const VerificationMeta(
    'lastLongitude',
  );
  @override
  late final GeneratedColumn<double> lastLongitude = GeneratedColumn<double>(
    'last_longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastWeatherMeta = const VerificationMeta(
    'lastWeather',
  );
  @override
  late final GeneratedColumn<String> lastWeather = GeneratedColumn<String>(
    'last_weather',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amapWebServiceKeyMeta = const VerificationMeta(
    'amapWebServiceKey',
  );
  @override
  late final GeneratedColumn<String> amapWebServiceKey =
      GeneratedColumn<String>(
        'amap_web_service_key',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _recommendationProfileMeta =
      const VerificationMeta('recommendationProfile');
  @override
  late final GeneratedColumn<String> recommendationProfile =
      GeneratedColumn<String>(
        'recommendation_profile',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('balanced'),
      );
  static const VerificationMeta _monthlyBudgetMeta = const VerificationMeta(
    'monthlyBudget',
  );
  @override
  late final GeneratedColumn<int> monthlyBudget = GeneratedColumn<int>(
    'monthly_budget',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mapSourceMeta = const VerificationMeta(
    'mapSource',
  );
  @override
  late final GeneratedColumn<String> mapSource = GeneratedColumn<String>(
    'map_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('amap'),
  );
  static const VerificationMeta _recentLocationsJsonMeta =
      const VerificationMeta('recentLocationsJson');
  @override
  late final GeneratedColumn<String> recentLocationsJson =
      GeneratedColumn<String>(
        'recent_locations_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    defaultBudget,
    defaultDistanceKm,
    defaultMealMode,
    restrictionsJson,
    tagWeightsJson,
    customTagsJson,
    aiEnabled,
    cloudSyncEnabled,
    supabaseUrl,
    supabaseAnonKey,
    syncScope,
    syncConflictStrategy,
    cloudConnectionState,
    cloudUserId,
    localDeviceId,
    authEmail,
    authIdentityKind,
    lastSyncedAt,
    lastSyncError,
    weatherApiKey,
    lastLatitude,
    lastLongitude,
    lastWeather,
    amapWebServiceKey,
    recommendationProfile,
    monthlyBudget,
    mapSource,
    recentLocationsJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPreferenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('default_budget')) {
      context.handle(
        _defaultBudgetMeta,
        defaultBudget.isAcceptableOrUnknown(
          data['default_budget']!,
          _defaultBudgetMeta,
        ),
      );
    }
    if (data.containsKey('default_distance_km')) {
      context.handle(
        _defaultDistanceKmMeta,
        defaultDistanceKm.isAcceptableOrUnknown(
          data['default_distance_km']!,
          _defaultDistanceKmMeta,
        ),
      );
    }
    if (data.containsKey('default_meal_mode')) {
      context.handle(
        _defaultMealModeMeta,
        defaultMealMode.isAcceptableOrUnknown(
          data['default_meal_mode']!,
          _defaultMealModeMeta,
        ),
      );
    }
    if (data.containsKey('restrictions_json')) {
      context.handle(
        _restrictionsJsonMeta,
        restrictionsJson.isAcceptableOrUnknown(
          data['restrictions_json']!,
          _restrictionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('tag_weights_json')) {
      context.handle(
        _tagWeightsJsonMeta,
        tagWeightsJson.isAcceptableOrUnknown(
          data['tag_weights_json']!,
          _tagWeightsJsonMeta,
        ),
      );
    }
    if (data.containsKey('custom_tags_json')) {
      context.handle(
        _customTagsJsonMeta,
        customTagsJson.isAcceptableOrUnknown(
          data['custom_tags_json']!,
          _customTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('ai_enabled')) {
      context.handle(
        _aiEnabledMeta,
        aiEnabled.isAcceptableOrUnknown(data['ai_enabled']!, _aiEnabledMeta),
      );
    }
    if (data.containsKey('cloud_sync_enabled')) {
      context.handle(
        _cloudSyncEnabledMeta,
        cloudSyncEnabled.isAcceptableOrUnknown(
          data['cloud_sync_enabled']!,
          _cloudSyncEnabledMeta,
        ),
      );
    }
    if (data.containsKey('supabase_url')) {
      context.handle(
        _supabaseUrlMeta,
        supabaseUrl.isAcceptableOrUnknown(
          data['supabase_url']!,
          _supabaseUrlMeta,
        ),
      );
    }
    if (data.containsKey('supabase_anon_key')) {
      context.handle(
        _supabaseAnonKeyMeta,
        supabaseAnonKey.isAcceptableOrUnknown(
          data['supabase_anon_key']!,
          _supabaseAnonKeyMeta,
        ),
      );
    }
    if (data.containsKey('sync_scope')) {
      context.handle(
        _syncScopeMeta,
        syncScope.isAcceptableOrUnknown(data['sync_scope']!, _syncScopeMeta),
      );
    }
    if (data.containsKey('sync_conflict_strategy')) {
      context.handle(
        _syncConflictStrategyMeta,
        syncConflictStrategy.isAcceptableOrUnknown(
          data['sync_conflict_strategy']!,
          _syncConflictStrategyMeta,
        ),
      );
    }
    if (data.containsKey('cloud_connection_state')) {
      context.handle(
        _cloudConnectionStateMeta,
        cloudConnectionState.isAcceptableOrUnknown(
          data['cloud_connection_state']!,
          _cloudConnectionStateMeta,
        ),
      );
    }
    if (data.containsKey('cloud_user_id')) {
      context.handle(
        _cloudUserIdMeta,
        cloudUserId.isAcceptableOrUnknown(
          data['cloud_user_id']!,
          _cloudUserIdMeta,
        ),
      );
    }
    if (data.containsKey('local_device_id')) {
      context.handle(
        _localDeviceIdMeta,
        localDeviceId.isAcceptableOrUnknown(
          data['local_device_id']!,
          _localDeviceIdMeta,
        ),
      );
    }
    if (data.containsKey('auth_email')) {
      context.handle(
        _authEmailMeta,
        authEmail.isAcceptableOrUnknown(data['auth_email']!, _authEmailMeta),
      );
    }
    if (data.containsKey('auth_identity_kind')) {
      context.handle(
        _authIdentityKindMeta,
        authIdentityKind.isAcceptableOrUnknown(
          data['auth_identity_kind']!,
          _authIdentityKindMeta,
        ),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
        _lastSyncErrorMeta,
        lastSyncError.isAcceptableOrUnknown(
          data['last_sync_error']!,
          _lastSyncErrorMeta,
        ),
      );
    }
    if (data.containsKey('weather_api_key')) {
      context.handle(
        _weatherApiKeyMeta,
        weatherApiKey.isAcceptableOrUnknown(
          data['weather_api_key']!,
          _weatherApiKeyMeta,
        ),
      );
    }
    if (data.containsKey('last_latitude')) {
      context.handle(
        _lastLatitudeMeta,
        lastLatitude.isAcceptableOrUnknown(
          data['last_latitude']!,
          _lastLatitudeMeta,
        ),
      );
    }
    if (data.containsKey('last_longitude')) {
      context.handle(
        _lastLongitudeMeta,
        lastLongitude.isAcceptableOrUnknown(
          data['last_longitude']!,
          _lastLongitudeMeta,
        ),
      );
    }
    if (data.containsKey('last_weather')) {
      context.handle(
        _lastWeatherMeta,
        lastWeather.isAcceptableOrUnknown(
          data['last_weather']!,
          _lastWeatherMeta,
        ),
      );
    }
    if (data.containsKey('amap_web_service_key')) {
      context.handle(
        _amapWebServiceKeyMeta,
        amapWebServiceKey.isAcceptableOrUnknown(
          data['amap_web_service_key']!,
          _amapWebServiceKeyMeta,
        ),
      );
    }
    if (data.containsKey('recommendation_profile')) {
      context.handle(
        _recommendationProfileMeta,
        recommendationProfile.isAcceptableOrUnknown(
          data['recommendation_profile']!,
          _recommendationProfileMeta,
        ),
      );
    }
    if (data.containsKey('monthly_budget')) {
      context.handle(
        _monthlyBudgetMeta,
        monthlyBudget.isAcceptableOrUnknown(
          data['monthly_budget']!,
          _monthlyBudgetMeta,
        ),
      );
    }
    if (data.containsKey('map_source')) {
      context.handle(
        _mapSourceMeta,
        mapSource.isAcceptableOrUnknown(data['map_source']!, _mapSourceMeta),
      );
    }
    if (data.containsKey('recent_locations_json')) {
      context.handle(
        _recentLocationsJsonMeta,
        recentLocationsJson.isAcceptableOrUnknown(
          data['recent_locations_json']!,
          _recentLocationsJsonMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserPreferenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPreferenceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      defaultBudget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_budget'],
      ),
      defaultDistanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_distance_km'],
      ),
      defaultMealMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_meal_mode'],
      )!,
      restrictionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restrictions_json'],
      )!,
      tagWeightsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag_weights_json'],
      )!,
      customTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_tags_json'],
      )!,
      aiEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ai_enabled'],
      )!,
      cloudSyncEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cloud_sync_enabled'],
      )!,
      supabaseUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supabase_url'],
      ),
      supabaseAnonKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supabase_anon_key'],
      ),
      syncScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_scope'],
      )!,
      syncConflictStrategy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_conflict_strategy'],
      )!,
      cloudConnectionState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cloud_connection_state'],
      )!,
      cloudUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cloud_user_id'],
      ),
      localDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_device_id'],
      ),
      authEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_email'],
      ),
      authIdentityKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_identity_kind'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
      lastSyncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_sync_error'],
      ),
      weatherApiKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weather_api_key'],
      ),
      lastLatitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_latitude'],
      ),
      lastLongitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_longitude'],
      ),
      lastWeather: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_weather'],
      ),
      amapWebServiceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}amap_web_service_key'],
      ),
      recommendationProfile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recommendation_profile'],
      )!,
      monthlyBudget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_budget'],
      ),
      mapSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}map_source'],
      )!,
      recentLocationsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recent_locations_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserPreferencesTable createAlias(String alias) {
    return $UserPreferencesTable(attachedDatabase, alias);
  }
}

class UserPreferenceRow extends DataClass
    implements Insertable<UserPreferenceRow> {
  final String id;
  final int? defaultBudget;
  final double? defaultDistanceKm;
  final String defaultMealMode;
  final String restrictionsJson;
  final String tagWeightsJson;
  final String customTagsJson;
  final bool aiEnabled;
  final bool cloudSyncEnabled;
  final String? supabaseUrl;
  final String? supabaseAnonKey;
  final String syncScope;
  final String syncConflictStrategy;
  final String cloudConnectionState;
  final String? cloudUserId;
  final String? localDeviceId;
  final String? authEmail;
  final String authIdentityKind;
  final DateTime? lastSyncedAt;
  final String? lastSyncError;
  final String? weatherApiKey;
  final double? lastLatitude;
  final double? lastLongitude;
  final String? lastWeather;
  final String? amapWebServiceKey;
  final String recommendationProfile;
  final int? monthlyBudget;
  final String mapSource;
  final String recentLocationsJson;
  final DateTime updatedAt;
  const UserPreferenceRow({
    required this.id,
    this.defaultBudget,
    this.defaultDistanceKm,
    required this.defaultMealMode,
    required this.restrictionsJson,
    required this.tagWeightsJson,
    required this.customTagsJson,
    required this.aiEnabled,
    required this.cloudSyncEnabled,
    this.supabaseUrl,
    this.supabaseAnonKey,
    required this.syncScope,
    required this.syncConflictStrategy,
    required this.cloudConnectionState,
    this.cloudUserId,
    this.localDeviceId,
    this.authEmail,
    required this.authIdentityKind,
    this.lastSyncedAt,
    this.lastSyncError,
    this.weatherApiKey,
    this.lastLatitude,
    this.lastLongitude,
    this.lastWeather,
    this.amapWebServiceKey,
    required this.recommendationProfile,
    this.monthlyBudget,
    required this.mapSource,
    required this.recentLocationsJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || defaultBudget != null) {
      map['default_budget'] = Variable<int>(defaultBudget);
    }
    if (!nullToAbsent || defaultDistanceKm != null) {
      map['default_distance_km'] = Variable<double>(defaultDistanceKm);
    }
    map['default_meal_mode'] = Variable<String>(defaultMealMode);
    map['restrictions_json'] = Variable<String>(restrictionsJson);
    map['tag_weights_json'] = Variable<String>(tagWeightsJson);
    map['custom_tags_json'] = Variable<String>(customTagsJson);
    map['ai_enabled'] = Variable<bool>(aiEnabled);
    map['cloud_sync_enabled'] = Variable<bool>(cloudSyncEnabled);
    if (!nullToAbsent || supabaseUrl != null) {
      map['supabase_url'] = Variable<String>(supabaseUrl);
    }
    if (!nullToAbsent || supabaseAnonKey != null) {
      map['supabase_anon_key'] = Variable<String>(supabaseAnonKey);
    }
    map['sync_scope'] = Variable<String>(syncScope);
    map['sync_conflict_strategy'] = Variable<String>(syncConflictStrategy);
    map['cloud_connection_state'] = Variable<String>(cloudConnectionState);
    if (!nullToAbsent || cloudUserId != null) {
      map['cloud_user_id'] = Variable<String>(cloudUserId);
    }
    if (!nullToAbsent || localDeviceId != null) {
      map['local_device_id'] = Variable<String>(localDeviceId);
    }
    if (!nullToAbsent || authEmail != null) {
      map['auth_email'] = Variable<String>(authEmail);
    }
    map['auth_identity_kind'] = Variable<String>(authIdentityKind);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    if (!nullToAbsent || weatherApiKey != null) {
      map['weather_api_key'] = Variable<String>(weatherApiKey);
    }
    if (!nullToAbsent || lastLatitude != null) {
      map['last_latitude'] = Variable<double>(lastLatitude);
    }
    if (!nullToAbsent || lastLongitude != null) {
      map['last_longitude'] = Variable<double>(lastLongitude);
    }
    if (!nullToAbsent || lastWeather != null) {
      map['last_weather'] = Variable<String>(lastWeather);
    }
    if (!nullToAbsent || amapWebServiceKey != null) {
      map['amap_web_service_key'] = Variable<String>(amapWebServiceKey);
    }
    map['recommendation_profile'] = Variable<String>(recommendationProfile);
    if (!nullToAbsent || monthlyBudget != null) {
      map['monthly_budget'] = Variable<int>(monthlyBudget);
    }
    map['map_source'] = Variable<String>(mapSource);
    map['recent_locations_json'] = Variable<String>(recentLocationsJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserPreferencesCompanion toCompanion(bool nullToAbsent) {
    return UserPreferencesCompanion(
      id: Value(id),
      defaultBudget: defaultBudget == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultBudget),
      defaultDistanceKm: defaultDistanceKm == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultDistanceKm),
      defaultMealMode: Value(defaultMealMode),
      restrictionsJson: Value(restrictionsJson),
      tagWeightsJson: Value(tagWeightsJson),
      customTagsJson: Value(customTagsJson),
      aiEnabled: Value(aiEnabled),
      cloudSyncEnabled: Value(cloudSyncEnabled),
      supabaseUrl: supabaseUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(supabaseUrl),
      supabaseAnonKey: supabaseAnonKey == null && nullToAbsent
          ? const Value.absent()
          : Value(supabaseAnonKey),
      syncScope: Value(syncScope),
      syncConflictStrategy: Value(syncConflictStrategy),
      cloudConnectionState: Value(cloudConnectionState),
      cloudUserId: cloudUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(cloudUserId),
      localDeviceId: localDeviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(localDeviceId),
      authEmail: authEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(authEmail),
      authIdentityKind: Value(authIdentityKind),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      weatherApiKey: weatherApiKey == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherApiKey),
      lastLatitude: lastLatitude == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLatitude),
      lastLongitude: lastLongitude == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLongitude),
      lastWeather: lastWeather == null && nullToAbsent
          ? const Value.absent()
          : Value(lastWeather),
      amapWebServiceKey: amapWebServiceKey == null && nullToAbsent
          ? const Value.absent()
          : Value(amapWebServiceKey),
      recommendationProfile: Value(recommendationProfile),
      monthlyBudget: monthlyBudget == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyBudget),
      mapSource: Value(mapSource),
      recentLocationsJson: Value(recentLocationsJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserPreferenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPreferenceRow(
      id: serializer.fromJson<String>(json['id']),
      defaultBudget: serializer.fromJson<int?>(json['defaultBudget']),
      defaultDistanceKm: serializer.fromJson<double?>(
        json['defaultDistanceKm'],
      ),
      defaultMealMode: serializer.fromJson<String>(json['defaultMealMode']),
      restrictionsJson: serializer.fromJson<String>(json['restrictionsJson']),
      tagWeightsJson: serializer.fromJson<String>(json['tagWeightsJson']),
      customTagsJson: serializer.fromJson<String>(json['customTagsJson']),
      aiEnabled: serializer.fromJson<bool>(json['aiEnabled']),
      cloudSyncEnabled: serializer.fromJson<bool>(json['cloudSyncEnabled']),
      supabaseUrl: serializer.fromJson<String?>(json['supabaseUrl']),
      supabaseAnonKey: serializer.fromJson<String?>(json['supabaseAnonKey']),
      syncScope: serializer.fromJson<String>(json['syncScope']),
      syncConflictStrategy: serializer.fromJson<String>(
        json['syncConflictStrategy'],
      ),
      cloudConnectionState: serializer.fromJson<String>(
        json['cloudConnectionState'],
      ),
      cloudUserId: serializer.fromJson<String?>(json['cloudUserId']),
      localDeviceId: serializer.fromJson<String?>(json['localDeviceId']),
      authEmail: serializer.fromJson<String?>(json['authEmail']),
      authIdentityKind: serializer.fromJson<String>(json['authIdentityKind']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      weatherApiKey: serializer.fromJson<String?>(json['weatherApiKey']),
      lastLatitude: serializer.fromJson<double?>(json['lastLatitude']),
      lastLongitude: serializer.fromJson<double?>(json['lastLongitude']),
      lastWeather: serializer.fromJson<String?>(json['lastWeather']),
      amapWebServiceKey: serializer.fromJson<String?>(
        json['amapWebServiceKey'],
      ),
      recommendationProfile: serializer.fromJson<String>(
        json['recommendationProfile'],
      ),
      monthlyBudget: serializer.fromJson<int?>(json['monthlyBudget']),
      mapSource: serializer.fromJson<String>(json['mapSource']),
      recentLocationsJson: serializer.fromJson<String>(
        json['recentLocationsJson'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'defaultBudget': serializer.toJson<int?>(defaultBudget),
      'defaultDistanceKm': serializer.toJson<double?>(defaultDistanceKm),
      'defaultMealMode': serializer.toJson<String>(defaultMealMode),
      'restrictionsJson': serializer.toJson<String>(restrictionsJson),
      'tagWeightsJson': serializer.toJson<String>(tagWeightsJson),
      'customTagsJson': serializer.toJson<String>(customTagsJson),
      'aiEnabled': serializer.toJson<bool>(aiEnabled),
      'cloudSyncEnabled': serializer.toJson<bool>(cloudSyncEnabled),
      'supabaseUrl': serializer.toJson<String?>(supabaseUrl),
      'supabaseAnonKey': serializer.toJson<String?>(supabaseAnonKey),
      'syncScope': serializer.toJson<String>(syncScope),
      'syncConflictStrategy': serializer.toJson<String>(syncConflictStrategy),
      'cloudConnectionState': serializer.toJson<String>(cloudConnectionState),
      'cloudUserId': serializer.toJson<String?>(cloudUserId),
      'localDeviceId': serializer.toJson<String?>(localDeviceId),
      'authEmail': serializer.toJson<String?>(authEmail),
      'authIdentityKind': serializer.toJson<String>(authIdentityKind),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'weatherApiKey': serializer.toJson<String?>(weatherApiKey),
      'lastLatitude': serializer.toJson<double?>(lastLatitude),
      'lastLongitude': serializer.toJson<double?>(lastLongitude),
      'lastWeather': serializer.toJson<String?>(lastWeather),
      'amapWebServiceKey': serializer.toJson<String?>(amapWebServiceKey),
      'recommendationProfile': serializer.toJson<String>(recommendationProfile),
      'monthlyBudget': serializer.toJson<int?>(monthlyBudget),
      'mapSource': serializer.toJson<String>(mapSource),
      'recentLocationsJson': serializer.toJson<String>(recentLocationsJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserPreferenceRow copyWith({
    String? id,
    Value<int?> defaultBudget = const Value.absent(),
    Value<double?> defaultDistanceKm = const Value.absent(),
    String? defaultMealMode,
    String? restrictionsJson,
    String? tagWeightsJson,
    String? customTagsJson,
    bool? aiEnabled,
    bool? cloudSyncEnabled,
    Value<String?> supabaseUrl = const Value.absent(),
    Value<String?> supabaseAnonKey = const Value.absent(),
    String? syncScope,
    String? syncConflictStrategy,
    String? cloudConnectionState,
    Value<String?> cloudUserId = const Value.absent(),
    Value<String?> localDeviceId = const Value.absent(),
    Value<String?> authEmail = const Value.absent(),
    String? authIdentityKind,
    Value<DateTime?> lastSyncedAt = const Value.absent(),
    Value<String?> lastSyncError = const Value.absent(),
    Value<String?> weatherApiKey = const Value.absent(),
    Value<double?> lastLatitude = const Value.absent(),
    Value<double?> lastLongitude = const Value.absent(),
    Value<String?> lastWeather = const Value.absent(),
    Value<String?> amapWebServiceKey = const Value.absent(),
    String? recommendationProfile,
    Value<int?> monthlyBudget = const Value.absent(),
    String? mapSource,
    String? recentLocationsJson,
    DateTime? updatedAt,
  }) => UserPreferenceRow(
    id: id ?? this.id,
    defaultBudget: defaultBudget.present
        ? defaultBudget.value
        : this.defaultBudget,
    defaultDistanceKm: defaultDistanceKm.present
        ? defaultDistanceKm.value
        : this.defaultDistanceKm,
    defaultMealMode: defaultMealMode ?? this.defaultMealMode,
    restrictionsJson: restrictionsJson ?? this.restrictionsJson,
    tagWeightsJson: tagWeightsJson ?? this.tagWeightsJson,
    customTagsJson: customTagsJson ?? this.customTagsJson,
    aiEnabled: aiEnabled ?? this.aiEnabled,
    cloudSyncEnabled: cloudSyncEnabled ?? this.cloudSyncEnabled,
    supabaseUrl: supabaseUrl.present ? supabaseUrl.value : this.supabaseUrl,
    supabaseAnonKey: supabaseAnonKey.present
        ? supabaseAnonKey.value
        : this.supabaseAnonKey,
    syncScope: syncScope ?? this.syncScope,
    syncConflictStrategy: syncConflictStrategy ?? this.syncConflictStrategy,
    cloudConnectionState: cloudConnectionState ?? this.cloudConnectionState,
    cloudUserId: cloudUserId.present ? cloudUserId.value : this.cloudUserId,
    localDeviceId: localDeviceId.present
        ? localDeviceId.value
        : this.localDeviceId,
    authEmail: authEmail.present ? authEmail.value : this.authEmail,
    authIdentityKind: authIdentityKind ?? this.authIdentityKind,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    lastSyncError: lastSyncError.present
        ? lastSyncError.value
        : this.lastSyncError,
    weatherApiKey: weatherApiKey.present
        ? weatherApiKey.value
        : this.weatherApiKey,
    lastLatitude: lastLatitude.present ? lastLatitude.value : this.lastLatitude,
    lastLongitude: lastLongitude.present
        ? lastLongitude.value
        : this.lastLongitude,
    lastWeather: lastWeather.present ? lastWeather.value : this.lastWeather,
    amapWebServiceKey: amapWebServiceKey.present
        ? amapWebServiceKey.value
        : this.amapWebServiceKey,
    recommendationProfile: recommendationProfile ?? this.recommendationProfile,
    monthlyBudget: monthlyBudget.present
        ? monthlyBudget.value
        : this.monthlyBudget,
    mapSource: mapSource ?? this.mapSource,
    recentLocationsJson: recentLocationsJson ?? this.recentLocationsJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserPreferenceRow copyWithCompanion(UserPreferencesCompanion data) {
    return UserPreferenceRow(
      id: data.id.present ? data.id.value : this.id,
      defaultBudget: data.defaultBudget.present
          ? data.defaultBudget.value
          : this.defaultBudget,
      defaultDistanceKm: data.defaultDistanceKm.present
          ? data.defaultDistanceKm.value
          : this.defaultDistanceKm,
      defaultMealMode: data.defaultMealMode.present
          ? data.defaultMealMode.value
          : this.defaultMealMode,
      restrictionsJson: data.restrictionsJson.present
          ? data.restrictionsJson.value
          : this.restrictionsJson,
      tagWeightsJson: data.tagWeightsJson.present
          ? data.tagWeightsJson.value
          : this.tagWeightsJson,
      customTagsJson: data.customTagsJson.present
          ? data.customTagsJson.value
          : this.customTagsJson,
      aiEnabled: data.aiEnabled.present ? data.aiEnabled.value : this.aiEnabled,
      cloudSyncEnabled: data.cloudSyncEnabled.present
          ? data.cloudSyncEnabled.value
          : this.cloudSyncEnabled,
      supabaseUrl: data.supabaseUrl.present
          ? data.supabaseUrl.value
          : this.supabaseUrl,
      supabaseAnonKey: data.supabaseAnonKey.present
          ? data.supabaseAnonKey.value
          : this.supabaseAnonKey,
      syncScope: data.syncScope.present ? data.syncScope.value : this.syncScope,
      syncConflictStrategy: data.syncConflictStrategy.present
          ? data.syncConflictStrategy.value
          : this.syncConflictStrategy,
      cloudConnectionState: data.cloudConnectionState.present
          ? data.cloudConnectionState.value
          : this.cloudConnectionState,
      cloudUserId: data.cloudUserId.present
          ? data.cloudUserId.value
          : this.cloudUserId,
      localDeviceId: data.localDeviceId.present
          ? data.localDeviceId.value
          : this.localDeviceId,
      authEmail: data.authEmail.present ? data.authEmail.value : this.authEmail,
      authIdentityKind: data.authIdentityKind.present
          ? data.authIdentityKind.value
          : this.authIdentityKind,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      weatherApiKey: data.weatherApiKey.present
          ? data.weatherApiKey.value
          : this.weatherApiKey,
      lastLatitude: data.lastLatitude.present
          ? data.lastLatitude.value
          : this.lastLatitude,
      lastLongitude: data.lastLongitude.present
          ? data.lastLongitude.value
          : this.lastLongitude,
      lastWeather: data.lastWeather.present
          ? data.lastWeather.value
          : this.lastWeather,
      amapWebServiceKey: data.amapWebServiceKey.present
          ? data.amapWebServiceKey.value
          : this.amapWebServiceKey,
      recommendationProfile: data.recommendationProfile.present
          ? data.recommendationProfile.value
          : this.recommendationProfile,
      monthlyBudget: data.monthlyBudget.present
          ? data.monthlyBudget.value
          : this.monthlyBudget,
      mapSource: data.mapSource.present ? data.mapSource.value : this.mapSource,
      recentLocationsJson: data.recentLocationsJson.present
          ? data.recentLocationsJson.value
          : this.recentLocationsJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferenceRow(')
          ..write('id: $id, ')
          ..write('defaultBudget: $defaultBudget, ')
          ..write('defaultDistanceKm: $defaultDistanceKm, ')
          ..write('defaultMealMode: $defaultMealMode, ')
          ..write('restrictionsJson: $restrictionsJson, ')
          ..write('tagWeightsJson: $tagWeightsJson, ')
          ..write('customTagsJson: $customTagsJson, ')
          ..write('aiEnabled: $aiEnabled, ')
          ..write('cloudSyncEnabled: $cloudSyncEnabled, ')
          ..write('supabaseUrl: $supabaseUrl, ')
          ..write('supabaseAnonKey: $supabaseAnonKey, ')
          ..write('syncScope: $syncScope, ')
          ..write('syncConflictStrategy: $syncConflictStrategy, ')
          ..write('cloudConnectionState: $cloudConnectionState, ')
          ..write('cloudUserId: $cloudUserId, ')
          ..write('localDeviceId: $localDeviceId, ')
          ..write('authEmail: $authEmail, ')
          ..write('authIdentityKind: $authIdentityKind, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('weatherApiKey: $weatherApiKey, ')
          ..write('lastLatitude: $lastLatitude, ')
          ..write('lastLongitude: $lastLongitude, ')
          ..write('lastWeather: $lastWeather, ')
          ..write('amapWebServiceKey: $amapWebServiceKey, ')
          ..write('recommendationProfile: $recommendationProfile, ')
          ..write('monthlyBudget: $monthlyBudget, ')
          ..write('mapSource: $mapSource, ')
          ..write('recentLocationsJson: $recentLocationsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    defaultBudget,
    defaultDistanceKm,
    defaultMealMode,
    restrictionsJson,
    tagWeightsJson,
    customTagsJson,
    aiEnabled,
    cloudSyncEnabled,
    supabaseUrl,
    supabaseAnonKey,
    syncScope,
    syncConflictStrategy,
    cloudConnectionState,
    cloudUserId,
    localDeviceId,
    authEmail,
    authIdentityKind,
    lastSyncedAt,
    lastSyncError,
    weatherApiKey,
    lastLatitude,
    lastLongitude,
    lastWeather,
    amapWebServiceKey,
    recommendationProfile,
    monthlyBudget,
    mapSource,
    recentLocationsJson,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPreferenceRow &&
          other.id == this.id &&
          other.defaultBudget == this.defaultBudget &&
          other.defaultDistanceKm == this.defaultDistanceKm &&
          other.defaultMealMode == this.defaultMealMode &&
          other.restrictionsJson == this.restrictionsJson &&
          other.tagWeightsJson == this.tagWeightsJson &&
          other.customTagsJson == this.customTagsJson &&
          other.aiEnabled == this.aiEnabled &&
          other.cloudSyncEnabled == this.cloudSyncEnabled &&
          other.supabaseUrl == this.supabaseUrl &&
          other.supabaseAnonKey == this.supabaseAnonKey &&
          other.syncScope == this.syncScope &&
          other.syncConflictStrategy == this.syncConflictStrategy &&
          other.cloudConnectionState == this.cloudConnectionState &&
          other.cloudUserId == this.cloudUserId &&
          other.localDeviceId == this.localDeviceId &&
          other.authEmail == this.authEmail &&
          other.authIdentityKind == this.authIdentityKind &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.weatherApiKey == this.weatherApiKey &&
          other.lastLatitude == this.lastLatitude &&
          other.lastLongitude == this.lastLongitude &&
          other.lastWeather == this.lastWeather &&
          other.amapWebServiceKey == this.amapWebServiceKey &&
          other.recommendationProfile == this.recommendationProfile &&
          other.monthlyBudget == this.monthlyBudget &&
          other.mapSource == this.mapSource &&
          other.recentLocationsJson == this.recentLocationsJson &&
          other.updatedAt == this.updatedAt);
}

class UserPreferencesCompanion extends UpdateCompanion<UserPreferenceRow> {
  final Value<String> id;
  final Value<int?> defaultBudget;
  final Value<double?> defaultDistanceKm;
  final Value<String> defaultMealMode;
  final Value<String> restrictionsJson;
  final Value<String> tagWeightsJson;
  final Value<String> customTagsJson;
  final Value<bool> aiEnabled;
  final Value<bool> cloudSyncEnabled;
  final Value<String?> supabaseUrl;
  final Value<String?> supabaseAnonKey;
  final Value<String> syncScope;
  final Value<String> syncConflictStrategy;
  final Value<String> cloudConnectionState;
  final Value<String?> cloudUserId;
  final Value<String?> localDeviceId;
  final Value<String?> authEmail;
  final Value<String> authIdentityKind;
  final Value<DateTime?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String?> weatherApiKey;
  final Value<double?> lastLatitude;
  final Value<double?> lastLongitude;
  final Value<String?> lastWeather;
  final Value<String?> amapWebServiceKey;
  final Value<String> recommendationProfile;
  final Value<int?> monthlyBudget;
  final Value<String> mapSource;
  final Value<String> recentLocationsJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserPreferencesCompanion({
    this.id = const Value.absent(),
    this.defaultBudget = const Value.absent(),
    this.defaultDistanceKm = const Value.absent(),
    this.defaultMealMode = const Value.absent(),
    this.restrictionsJson = const Value.absent(),
    this.tagWeightsJson = const Value.absent(),
    this.customTagsJson = const Value.absent(),
    this.aiEnabled = const Value.absent(),
    this.cloudSyncEnabled = const Value.absent(),
    this.supabaseUrl = const Value.absent(),
    this.supabaseAnonKey = const Value.absent(),
    this.syncScope = const Value.absent(),
    this.syncConflictStrategy = const Value.absent(),
    this.cloudConnectionState = const Value.absent(),
    this.cloudUserId = const Value.absent(),
    this.localDeviceId = const Value.absent(),
    this.authEmail = const Value.absent(),
    this.authIdentityKind = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.weatherApiKey = const Value.absent(),
    this.lastLatitude = const Value.absent(),
    this.lastLongitude = const Value.absent(),
    this.lastWeather = const Value.absent(),
    this.amapWebServiceKey = const Value.absent(),
    this.recommendationProfile = const Value.absent(),
    this.monthlyBudget = const Value.absent(),
    this.mapSource = const Value.absent(),
    this.recentLocationsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserPreferencesCompanion.insert({
    required String id,
    this.defaultBudget = const Value.absent(),
    this.defaultDistanceKm = const Value.absent(),
    this.defaultMealMode = const Value.absent(),
    this.restrictionsJson = const Value.absent(),
    this.tagWeightsJson = const Value.absent(),
    this.customTagsJson = const Value.absent(),
    this.aiEnabled = const Value.absent(),
    this.cloudSyncEnabled = const Value.absent(),
    this.supabaseUrl = const Value.absent(),
    this.supabaseAnonKey = const Value.absent(),
    this.syncScope = const Value.absent(),
    this.syncConflictStrategy = const Value.absent(),
    this.cloudConnectionState = const Value.absent(),
    this.cloudUserId = const Value.absent(),
    this.localDeviceId = const Value.absent(),
    this.authEmail = const Value.absent(),
    this.authIdentityKind = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.weatherApiKey = const Value.absent(),
    this.lastLatitude = const Value.absent(),
    this.lastLongitude = const Value.absent(),
    this.lastWeather = const Value.absent(),
    this.amapWebServiceKey = const Value.absent(),
    this.recommendationProfile = const Value.absent(),
    this.monthlyBudget = const Value.absent(),
    this.mapSource = const Value.absent(),
    this.recentLocationsJson = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<UserPreferenceRow> custom({
    Expression<String>? id,
    Expression<int>? defaultBudget,
    Expression<double>? defaultDistanceKm,
    Expression<String>? defaultMealMode,
    Expression<String>? restrictionsJson,
    Expression<String>? tagWeightsJson,
    Expression<String>? customTagsJson,
    Expression<bool>? aiEnabled,
    Expression<bool>? cloudSyncEnabled,
    Expression<String>? supabaseUrl,
    Expression<String>? supabaseAnonKey,
    Expression<String>? syncScope,
    Expression<String>? syncConflictStrategy,
    Expression<String>? cloudConnectionState,
    Expression<String>? cloudUserId,
    Expression<String>? localDeviceId,
    Expression<String>? authEmail,
    Expression<String>? authIdentityKind,
    Expression<DateTime>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? weatherApiKey,
    Expression<double>? lastLatitude,
    Expression<double>? lastLongitude,
    Expression<String>? lastWeather,
    Expression<String>? amapWebServiceKey,
    Expression<String>? recommendationProfile,
    Expression<int>? monthlyBudget,
    Expression<String>? mapSource,
    Expression<String>? recentLocationsJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (defaultBudget != null) 'default_budget': defaultBudget,
      if (defaultDistanceKm != null) 'default_distance_km': defaultDistanceKm,
      if (defaultMealMode != null) 'default_meal_mode': defaultMealMode,
      if (restrictionsJson != null) 'restrictions_json': restrictionsJson,
      if (tagWeightsJson != null) 'tag_weights_json': tagWeightsJson,
      if (customTagsJson != null) 'custom_tags_json': customTagsJson,
      if (aiEnabled != null) 'ai_enabled': aiEnabled,
      if (cloudSyncEnabled != null) 'cloud_sync_enabled': cloudSyncEnabled,
      if (supabaseUrl != null) 'supabase_url': supabaseUrl,
      if (supabaseAnonKey != null) 'supabase_anon_key': supabaseAnonKey,
      if (syncScope != null) 'sync_scope': syncScope,
      if (syncConflictStrategy != null)
        'sync_conflict_strategy': syncConflictStrategy,
      if (cloudConnectionState != null)
        'cloud_connection_state': cloudConnectionState,
      if (cloudUserId != null) 'cloud_user_id': cloudUserId,
      if (localDeviceId != null) 'local_device_id': localDeviceId,
      if (authEmail != null) 'auth_email': authEmail,
      if (authIdentityKind != null) 'auth_identity_kind': authIdentityKind,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (weatherApiKey != null) 'weather_api_key': weatherApiKey,
      if (lastLatitude != null) 'last_latitude': lastLatitude,
      if (lastLongitude != null) 'last_longitude': lastLongitude,
      if (lastWeather != null) 'last_weather': lastWeather,
      if (amapWebServiceKey != null) 'amap_web_service_key': amapWebServiceKey,
      if (recommendationProfile != null)
        'recommendation_profile': recommendationProfile,
      if (monthlyBudget != null) 'monthly_budget': monthlyBudget,
      if (mapSource != null) 'map_source': mapSource,
      if (recentLocationsJson != null)
        'recent_locations_json': recentLocationsJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserPreferencesCompanion copyWith({
    Value<String>? id,
    Value<int?>? defaultBudget,
    Value<double?>? defaultDistanceKm,
    Value<String>? defaultMealMode,
    Value<String>? restrictionsJson,
    Value<String>? tagWeightsJson,
    Value<String>? customTagsJson,
    Value<bool>? aiEnabled,
    Value<bool>? cloudSyncEnabled,
    Value<String?>? supabaseUrl,
    Value<String?>? supabaseAnonKey,
    Value<String>? syncScope,
    Value<String>? syncConflictStrategy,
    Value<String>? cloudConnectionState,
    Value<String?>? cloudUserId,
    Value<String?>? localDeviceId,
    Value<String?>? authEmail,
    Value<String>? authIdentityKind,
    Value<DateTime?>? lastSyncedAt,
    Value<String?>? lastSyncError,
    Value<String?>? weatherApiKey,
    Value<double?>? lastLatitude,
    Value<double?>? lastLongitude,
    Value<String?>? lastWeather,
    Value<String?>? amapWebServiceKey,
    Value<String>? recommendationProfile,
    Value<int?>? monthlyBudget,
    Value<String>? mapSource,
    Value<String>? recentLocationsJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserPreferencesCompanion(
      id: id ?? this.id,
      defaultBudget: defaultBudget ?? this.defaultBudget,
      defaultDistanceKm: defaultDistanceKm ?? this.defaultDistanceKm,
      defaultMealMode: defaultMealMode ?? this.defaultMealMode,
      restrictionsJson: restrictionsJson ?? this.restrictionsJson,
      tagWeightsJson: tagWeightsJson ?? this.tagWeightsJson,
      customTagsJson: customTagsJson ?? this.customTagsJson,
      aiEnabled: aiEnabled ?? this.aiEnabled,
      cloudSyncEnabled: cloudSyncEnabled ?? this.cloudSyncEnabled,
      supabaseUrl: supabaseUrl ?? this.supabaseUrl,
      supabaseAnonKey: supabaseAnonKey ?? this.supabaseAnonKey,
      syncScope: syncScope ?? this.syncScope,
      syncConflictStrategy: syncConflictStrategy ?? this.syncConflictStrategy,
      cloudConnectionState: cloudConnectionState ?? this.cloudConnectionState,
      cloudUserId: cloudUserId ?? this.cloudUserId,
      localDeviceId: localDeviceId ?? this.localDeviceId,
      authEmail: authEmail ?? this.authEmail,
      authIdentityKind: authIdentityKind ?? this.authIdentityKind,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      weatherApiKey: weatherApiKey ?? this.weatherApiKey,
      lastLatitude: lastLatitude ?? this.lastLatitude,
      lastLongitude: lastLongitude ?? this.lastLongitude,
      lastWeather: lastWeather ?? this.lastWeather,
      amapWebServiceKey: amapWebServiceKey ?? this.amapWebServiceKey,
      recommendationProfile:
          recommendationProfile ?? this.recommendationProfile,
      monthlyBudget: monthlyBudget ?? this.monthlyBudget,
      mapSource: mapSource ?? this.mapSource,
      recentLocationsJson: recentLocationsJson ?? this.recentLocationsJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (defaultBudget.present) {
      map['default_budget'] = Variable<int>(defaultBudget.value);
    }
    if (defaultDistanceKm.present) {
      map['default_distance_km'] = Variable<double>(defaultDistanceKm.value);
    }
    if (defaultMealMode.present) {
      map['default_meal_mode'] = Variable<String>(defaultMealMode.value);
    }
    if (restrictionsJson.present) {
      map['restrictions_json'] = Variable<String>(restrictionsJson.value);
    }
    if (tagWeightsJson.present) {
      map['tag_weights_json'] = Variable<String>(tagWeightsJson.value);
    }
    if (customTagsJson.present) {
      map['custom_tags_json'] = Variable<String>(customTagsJson.value);
    }
    if (aiEnabled.present) {
      map['ai_enabled'] = Variable<bool>(aiEnabled.value);
    }
    if (cloudSyncEnabled.present) {
      map['cloud_sync_enabled'] = Variable<bool>(cloudSyncEnabled.value);
    }
    if (supabaseUrl.present) {
      map['supabase_url'] = Variable<String>(supabaseUrl.value);
    }
    if (supabaseAnonKey.present) {
      map['supabase_anon_key'] = Variable<String>(supabaseAnonKey.value);
    }
    if (syncScope.present) {
      map['sync_scope'] = Variable<String>(syncScope.value);
    }
    if (syncConflictStrategy.present) {
      map['sync_conflict_strategy'] = Variable<String>(
        syncConflictStrategy.value,
      );
    }
    if (cloudConnectionState.present) {
      map['cloud_connection_state'] = Variable<String>(
        cloudConnectionState.value,
      );
    }
    if (cloudUserId.present) {
      map['cloud_user_id'] = Variable<String>(cloudUserId.value);
    }
    if (localDeviceId.present) {
      map['local_device_id'] = Variable<String>(localDeviceId.value);
    }
    if (authEmail.present) {
      map['auth_email'] = Variable<String>(authEmail.value);
    }
    if (authIdentityKind.present) {
      map['auth_identity_kind'] = Variable<String>(authIdentityKind.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (weatherApiKey.present) {
      map['weather_api_key'] = Variable<String>(weatherApiKey.value);
    }
    if (lastLatitude.present) {
      map['last_latitude'] = Variable<double>(lastLatitude.value);
    }
    if (lastLongitude.present) {
      map['last_longitude'] = Variable<double>(lastLongitude.value);
    }
    if (lastWeather.present) {
      map['last_weather'] = Variable<String>(lastWeather.value);
    }
    if (amapWebServiceKey.present) {
      map['amap_web_service_key'] = Variable<String>(amapWebServiceKey.value);
    }
    if (recommendationProfile.present) {
      map['recommendation_profile'] = Variable<String>(
        recommendationProfile.value,
      );
    }
    if (monthlyBudget.present) {
      map['monthly_budget'] = Variable<int>(monthlyBudget.value);
    }
    if (mapSource.present) {
      map['map_source'] = Variable<String>(mapSource.value);
    }
    if (recentLocationsJson.present) {
      map['recent_locations_json'] = Variable<String>(
        recentLocationsJson.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('defaultBudget: $defaultBudget, ')
          ..write('defaultDistanceKm: $defaultDistanceKm, ')
          ..write('defaultMealMode: $defaultMealMode, ')
          ..write('restrictionsJson: $restrictionsJson, ')
          ..write('tagWeightsJson: $tagWeightsJson, ')
          ..write('customTagsJson: $customTagsJson, ')
          ..write('aiEnabled: $aiEnabled, ')
          ..write('cloudSyncEnabled: $cloudSyncEnabled, ')
          ..write('supabaseUrl: $supabaseUrl, ')
          ..write('supabaseAnonKey: $supabaseAnonKey, ')
          ..write('syncScope: $syncScope, ')
          ..write('syncConflictStrategy: $syncConflictStrategy, ')
          ..write('cloudConnectionState: $cloudConnectionState, ')
          ..write('cloudUserId: $cloudUserId, ')
          ..write('localDeviceId: $localDeviceId, ')
          ..write('authEmail: $authEmail, ')
          ..write('authIdentityKind: $authIdentityKind, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('weatherApiKey: $weatherApiKey, ')
          ..write('lastLatitude: $lastLatitude, ')
          ..write('lastLongitude: $lastLongitude, ')
          ..write('lastWeather: $lastWeather, ')
          ..write('amapWebServiceKey: $amapWebServiceKey, ')
          ..write('recommendationProfile: $recommendationProfile, ')
          ..write('monthlyBudget: $monthlyBudget, ')
          ..write('mapSource: $mapSource, ')
          ..write('recentLocationsJson: $recentLocationsJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VoteRoomsTable extends VoteRooms
    with TableInfo<$VoteRoomsTable, VoteRoomRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoteRoomsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _roomCodeMeta = const VerificationMeta(
    'roomCode',
  );
  @override
  late final GeneratedColumn<String> roomCode = GeneratedColumn<String>(
    'room_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shareLinkMeta = const VerificationMeta(
    'shareLink',
  );
  @override
  late final GeneratedColumn<String> shareLink = GeneratedColumn<String>(
    'share_link',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _budgetMeta = const VerificationMeta('budget');
  @override
  late final GeneratedColumn<int> budget = GeneratedColumn<int>(
    'budget',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxDistanceKmMeta = const VerificationMeta(
    'maxDistanceKm',
  );
  @override
  late final GeneratedColumn<double> maxDistanceKm = GeneratedColumn<double>(
    'max_distance_km',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _candidateCountMeta = const VerificationMeta(
    'candidateCount',
  );
  @override
  late final GeneratedColumn<int> candidateCount = GeneratedColumn<int>(
    'candidate_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allowNewCandidatesMeta =
      const VerificationMeta('allowNewCandidates');
  @override
  late final GeneratedColumn<bool> allowNewCandidates = GeneratedColumn<bool>(
    'allow_new_candidates',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_new_candidates" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCreatorMeta = const VerificationMeta(
    'isCreator',
  );
  @override
  late final GeneratedColumn<bool> isCreator = GeneratedColumn<bool>(
    'is_creator',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_creator" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    status,
    roomCode,
    remoteId,
    shareLink,
    isSynced,
    budget,
    maxDistanceKm,
    candidateCount,
    allowNewCandidates,
    endedAt,
    isCreator,
    createdAt,
    expiresAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vote_rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoteRoomRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('room_code')) {
      context.handle(
        _roomCodeMeta,
        roomCode.isAcceptableOrUnknown(data['room_code']!, _roomCodeMeta),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('share_link')) {
      context.handle(
        _shareLinkMeta,
        shareLink.isAcceptableOrUnknown(data['share_link']!, _shareLinkMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('budget')) {
      context.handle(
        _budgetMeta,
        budget.isAcceptableOrUnknown(data['budget']!, _budgetMeta),
      );
    }
    if (data.containsKey('max_distance_km')) {
      context.handle(
        _maxDistanceKmMeta,
        maxDistanceKm.isAcceptableOrUnknown(
          data['max_distance_km']!,
          _maxDistanceKmMeta,
        ),
      );
    }
    if (data.containsKey('candidate_count')) {
      context.handle(
        _candidateCountMeta,
        candidateCount.isAcceptableOrUnknown(
          data['candidate_count']!,
          _candidateCountMeta,
        ),
      );
    }
    if (data.containsKey('allow_new_candidates')) {
      context.handle(
        _allowNewCandidatesMeta,
        allowNewCandidates.isAcceptableOrUnknown(
          data['allow_new_candidates']!,
          _allowNewCandidatesMeta,
        ),
      );
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('is_creator')) {
      context.handle(
        _isCreatorMeta,
        isCreator.isAcceptableOrUnknown(data['is_creator']!, _isCreatorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoteRoomRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoteRoomRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      roomCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_code'],
      ),
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      shareLink: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}share_link'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      budget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}budget'],
      ),
      maxDistanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_distance_km'],
      ),
      candidateCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}candidate_count'],
      ),
      allowNewCandidates: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_new_candidates'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      isCreator: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_creator'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      ),
    );
  }

  @override
  $VoteRoomsTable createAlias(String alias) {
    return $VoteRoomsTable(attachedDatabase, alias);
  }
}

class VoteRoomRow extends DataClass implements Insertable<VoteRoomRow> {
  final String id;
  final String title;
  final String status;
  final String? roomCode;
  final String? remoteId;
  final String? shareLink;
  final bool isSynced;
  final int? budget;
  final double? maxDistanceKm;
  final int? candidateCount;
  final bool allowNewCandidates;
  final DateTime? endedAt;
  final bool isCreator;
  final DateTime createdAt;
  final DateTime? expiresAt;
  const VoteRoomRow({
    required this.id,
    required this.title,
    required this.status,
    this.roomCode,
    this.remoteId,
    this.shareLink,
    required this.isSynced,
    this.budget,
    this.maxDistanceKm,
    this.candidateCount,
    required this.allowNewCandidates,
    this.endedAt,
    required this.isCreator,
    required this.createdAt,
    this.expiresAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || roomCode != null) {
      map['room_code'] = Variable<String>(roomCode);
    }
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    if (!nullToAbsent || shareLink != null) {
      map['share_link'] = Variable<String>(shareLink);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || budget != null) {
      map['budget'] = Variable<int>(budget);
    }
    if (!nullToAbsent || maxDistanceKm != null) {
      map['max_distance_km'] = Variable<double>(maxDistanceKm);
    }
    if (!nullToAbsent || candidateCount != null) {
      map['candidate_count'] = Variable<int>(candidateCount);
    }
    map['allow_new_candidates'] = Variable<bool>(allowNewCandidates);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['is_creator'] = Variable<bool>(isCreator);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    return map;
  }

  VoteRoomsCompanion toCompanion(bool nullToAbsent) {
    return VoteRoomsCompanion(
      id: Value(id),
      title: Value(title),
      status: Value(status),
      roomCode: roomCode == null && nullToAbsent
          ? const Value.absent()
          : Value(roomCode),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      shareLink: shareLink == null && nullToAbsent
          ? const Value.absent()
          : Value(shareLink),
      isSynced: Value(isSynced),
      budget: budget == null && nullToAbsent
          ? const Value.absent()
          : Value(budget),
      maxDistanceKm: maxDistanceKm == null && nullToAbsent
          ? const Value.absent()
          : Value(maxDistanceKm),
      candidateCount: candidateCount == null && nullToAbsent
          ? const Value.absent()
          : Value(candidateCount),
      allowNewCandidates: Value(allowNewCandidates),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      isCreator: Value(isCreator),
      createdAt: Value(createdAt),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
    );
  }

  factory VoteRoomRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoteRoomRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      status: serializer.fromJson<String>(json['status']),
      roomCode: serializer.fromJson<String?>(json['roomCode']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      shareLink: serializer.fromJson<String?>(json['shareLink']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      budget: serializer.fromJson<int?>(json['budget']),
      maxDistanceKm: serializer.fromJson<double?>(json['maxDistanceKm']),
      candidateCount: serializer.fromJson<int?>(json['candidateCount']),
      allowNewCandidates: serializer.fromJson<bool>(json['allowNewCandidates']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      isCreator: serializer.fromJson<bool>(json['isCreator']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      expiresAt: serializer.fromJson<DateTime?>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'status': serializer.toJson<String>(status),
      'roomCode': serializer.toJson<String?>(roomCode),
      'remoteId': serializer.toJson<String?>(remoteId),
      'shareLink': serializer.toJson<String?>(shareLink),
      'isSynced': serializer.toJson<bool>(isSynced),
      'budget': serializer.toJson<int?>(budget),
      'maxDistanceKm': serializer.toJson<double?>(maxDistanceKm),
      'candidateCount': serializer.toJson<int?>(candidateCount),
      'allowNewCandidates': serializer.toJson<bool>(allowNewCandidates),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'isCreator': serializer.toJson<bool>(isCreator),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'expiresAt': serializer.toJson<DateTime?>(expiresAt),
    };
  }

  VoteRoomRow copyWith({
    String? id,
    String? title,
    String? status,
    Value<String?> roomCode = const Value.absent(),
    Value<String?> remoteId = const Value.absent(),
    Value<String?> shareLink = const Value.absent(),
    bool? isSynced,
    Value<int?> budget = const Value.absent(),
    Value<double?> maxDistanceKm = const Value.absent(),
    Value<int?> candidateCount = const Value.absent(),
    bool? allowNewCandidates,
    Value<DateTime?> endedAt = const Value.absent(),
    bool? isCreator,
    DateTime? createdAt,
    Value<DateTime?> expiresAt = const Value.absent(),
  }) => VoteRoomRow(
    id: id ?? this.id,
    title: title ?? this.title,
    status: status ?? this.status,
    roomCode: roomCode.present ? roomCode.value : this.roomCode,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    shareLink: shareLink.present ? shareLink.value : this.shareLink,
    isSynced: isSynced ?? this.isSynced,
    budget: budget.present ? budget.value : this.budget,
    maxDistanceKm: maxDistanceKm.present
        ? maxDistanceKm.value
        : this.maxDistanceKm,
    candidateCount: candidateCount.present
        ? candidateCount.value
        : this.candidateCount,
    allowNewCandidates: allowNewCandidates ?? this.allowNewCandidates,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    isCreator: isCreator ?? this.isCreator,
    createdAt: createdAt ?? this.createdAt,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
  );
  VoteRoomRow copyWithCompanion(VoteRoomsCompanion data) {
    return VoteRoomRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      status: data.status.present ? data.status.value : this.status,
      roomCode: data.roomCode.present ? data.roomCode.value : this.roomCode,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      shareLink: data.shareLink.present ? data.shareLink.value : this.shareLink,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      budget: data.budget.present ? data.budget.value : this.budget,
      maxDistanceKm: data.maxDistanceKm.present
          ? data.maxDistanceKm.value
          : this.maxDistanceKm,
      candidateCount: data.candidateCount.present
          ? data.candidateCount.value
          : this.candidateCount,
      allowNewCandidates: data.allowNewCandidates.present
          ? data.allowNewCandidates.value
          : this.allowNewCandidates,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      isCreator: data.isCreator.present ? data.isCreator.value : this.isCreator,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoteRoomRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('roomCode: $roomCode, ')
          ..write('remoteId: $remoteId, ')
          ..write('shareLink: $shareLink, ')
          ..write('isSynced: $isSynced, ')
          ..write('budget: $budget, ')
          ..write('maxDistanceKm: $maxDistanceKm, ')
          ..write('candidateCount: $candidateCount, ')
          ..write('allowNewCandidates: $allowNewCandidates, ')
          ..write('endedAt: $endedAt, ')
          ..write('isCreator: $isCreator, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    status,
    roomCode,
    remoteId,
    shareLink,
    isSynced,
    budget,
    maxDistanceKm,
    candidateCount,
    allowNewCandidates,
    endedAt,
    isCreator,
    createdAt,
    expiresAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoteRoomRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.status == this.status &&
          other.roomCode == this.roomCode &&
          other.remoteId == this.remoteId &&
          other.shareLink == this.shareLink &&
          other.isSynced == this.isSynced &&
          other.budget == this.budget &&
          other.maxDistanceKm == this.maxDistanceKm &&
          other.candidateCount == this.candidateCount &&
          other.allowNewCandidates == this.allowNewCandidates &&
          other.endedAt == this.endedAt &&
          other.isCreator == this.isCreator &&
          other.createdAt == this.createdAt &&
          other.expiresAt == this.expiresAt);
}

class VoteRoomsCompanion extends UpdateCompanion<VoteRoomRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> status;
  final Value<String?> roomCode;
  final Value<String?> remoteId;
  final Value<String?> shareLink;
  final Value<bool> isSynced;
  final Value<int?> budget;
  final Value<double?> maxDistanceKm;
  final Value<int?> candidateCount;
  final Value<bool> allowNewCandidates;
  final Value<DateTime?> endedAt;
  final Value<bool> isCreator;
  final Value<DateTime> createdAt;
  final Value<DateTime?> expiresAt;
  final Value<int> rowid;
  const VoteRoomsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.status = const Value.absent(),
    this.roomCode = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.shareLink = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.budget = const Value.absent(),
    this.maxDistanceKm = const Value.absent(),
    this.candidateCount = const Value.absent(),
    this.allowNewCandidates = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.isCreator = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoteRoomsCompanion.insert({
    required String id,
    required String title,
    this.status = const Value.absent(),
    this.roomCode = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.shareLink = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.budget = const Value.absent(),
    this.maxDistanceKm = const Value.absent(),
    this.candidateCount = const Value.absent(),
    this.allowNewCandidates = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.isCreator = const Value.absent(),
    required DateTime createdAt,
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<VoteRoomRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? status,
    Expression<String>? roomCode,
    Expression<String>? remoteId,
    Expression<String>? shareLink,
    Expression<bool>? isSynced,
    Expression<int>? budget,
    Expression<double>? maxDistanceKm,
    Expression<int>? candidateCount,
    Expression<bool>? allowNewCandidates,
    Expression<DateTime>? endedAt,
    Expression<bool>? isCreator,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (status != null) 'status': status,
      if (roomCode != null) 'room_code': roomCode,
      if (remoteId != null) 'remote_id': remoteId,
      if (shareLink != null) 'share_link': shareLink,
      if (isSynced != null) 'is_synced': isSynced,
      if (budget != null) 'budget': budget,
      if (maxDistanceKm != null) 'max_distance_km': maxDistanceKm,
      if (candidateCount != null) 'candidate_count': candidateCount,
      if (allowNewCandidates != null)
        'allow_new_candidates': allowNewCandidates,
      if (endedAt != null) 'ended_at': endedAt,
      if (isCreator != null) 'is_creator': isCreator,
      if (createdAt != null) 'created_at': createdAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoteRoomsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? status,
    Value<String?>? roomCode,
    Value<String?>? remoteId,
    Value<String?>? shareLink,
    Value<bool>? isSynced,
    Value<int?>? budget,
    Value<double?>? maxDistanceKm,
    Value<int?>? candidateCount,
    Value<bool>? allowNewCandidates,
    Value<DateTime?>? endedAt,
    Value<bool>? isCreator,
    Value<DateTime>? createdAt,
    Value<DateTime?>? expiresAt,
    Value<int>? rowid,
  }) {
    return VoteRoomsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      status: status ?? this.status,
      roomCode: roomCode ?? this.roomCode,
      remoteId: remoteId ?? this.remoteId,
      shareLink: shareLink ?? this.shareLink,
      isSynced: isSynced ?? this.isSynced,
      budget: budget ?? this.budget,
      maxDistanceKm: maxDistanceKm ?? this.maxDistanceKm,
      candidateCount: candidateCount ?? this.candidateCount,
      allowNewCandidates: allowNewCandidates ?? this.allowNewCandidates,
      endedAt: endedAt ?? this.endedAt,
      isCreator: isCreator ?? this.isCreator,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (roomCode.present) {
      map['room_code'] = Variable<String>(roomCode.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (shareLink.present) {
      map['share_link'] = Variable<String>(shareLink.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (budget.present) {
      map['budget'] = Variable<int>(budget.value);
    }
    if (maxDistanceKm.present) {
      map['max_distance_km'] = Variable<double>(maxDistanceKm.value);
    }
    if (candidateCount.present) {
      map['candidate_count'] = Variable<int>(candidateCount.value);
    }
    if (allowNewCandidates.present) {
      map['allow_new_candidates'] = Variable<bool>(allowNewCandidates.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (isCreator.present) {
      map['is_creator'] = Variable<bool>(isCreator.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoteRoomsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('roomCode: $roomCode, ')
          ..write('remoteId: $remoteId, ')
          ..write('shareLink: $shareLink, ')
          ..write('isSynced: $isSynced, ')
          ..write('budget: $budget, ')
          ..write('maxDistanceKm: $maxDistanceKm, ')
          ..write('candidateCount: $candidateCount, ')
          ..write('allowNewCandidates: $allowNewCandidates, ')
          ..write('endedAt: $endedAt, ')
          ..write('isCreator: $isCreator, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VoteOptionsTable extends VoteOptions
    with TableInfo<$VoteOptionsTable, VoteOptionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoteOptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vote_rooms (id)',
    ),
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceKmMeta = const VerificationMeta(
    'distanceKm',
  );
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
    'distance_km',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomId,
    targetType,
    targetId,
    title,
    price,
    distanceKm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vote_options';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoteOptionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    }
    if (data.containsKey('distance_km')) {
      context.handle(
        _distanceKmMeta,
        distanceKm.isAcceptableOrUnknown(data['distance_km']!, _distanceKmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoteOptionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoteOptionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      ),
      distanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_km'],
      ),
    );
  }

  @override
  $VoteOptionsTable createAlias(String alias) {
    return $VoteOptionsTable(attachedDatabase, alias);
  }
}

class VoteOptionRow extends DataClass implements Insertable<VoteOptionRow> {
  final String id;
  final String roomId;
  final String targetType;
  final String targetId;
  final String title;
  final int? price;
  final double? distanceKm;
  const VoteOptionRow({
    required this.id,
    required this.roomId,
    required this.targetType,
    required this.targetId,
    required this.title,
    this.price,
    this.distanceKm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['room_id'] = Variable<String>(roomId);
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<String>(targetId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || price != null) {
      map['price'] = Variable<int>(price);
    }
    if (!nullToAbsent || distanceKm != null) {
      map['distance_km'] = Variable<double>(distanceKm);
    }
    return map;
  }

  VoteOptionsCompanion toCompanion(bool nullToAbsent) {
    return VoteOptionsCompanion(
      id: Value(id),
      roomId: Value(roomId),
      targetType: Value(targetType),
      targetId: Value(targetId),
      title: Value(title),
      price: price == null && nullToAbsent
          ? const Value.absent()
          : Value(price),
      distanceKm: distanceKm == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceKm),
    );
  }

  factory VoteOptionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoteOptionRow(
      id: serializer.fromJson<String>(json['id']),
      roomId: serializer.fromJson<String>(json['roomId']),
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String>(json['targetId']),
      title: serializer.fromJson<String>(json['title']),
      price: serializer.fromJson<int?>(json['price']),
      distanceKm: serializer.fromJson<double?>(json['distanceKm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'roomId': serializer.toJson<String>(roomId),
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String>(targetId),
      'title': serializer.toJson<String>(title),
      'price': serializer.toJson<int?>(price),
      'distanceKm': serializer.toJson<double?>(distanceKm),
    };
  }

  VoteOptionRow copyWith({
    String? id,
    String? roomId,
    String? targetType,
    String? targetId,
    String? title,
    Value<int?> price = const Value.absent(),
    Value<double?> distanceKm = const Value.absent(),
  }) => VoteOptionRow(
    id: id ?? this.id,
    roomId: roomId ?? this.roomId,
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    title: title ?? this.title,
    price: price.present ? price.value : this.price,
    distanceKm: distanceKm.present ? distanceKm.value : this.distanceKm,
  );
  VoteOptionRow copyWithCompanion(VoteOptionsCompanion data) {
    return VoteOptionRow(
      id: data.id.present ? data.id.value : this.id,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      title: data.title.present ? data.title.value : this.title,
      price: data.price.present ? data.price.value : this.price,
      distanceKm: data.distanceKm.present
          ? data.distanceKm.value
          : this.distanceKm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoteOptionRow(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('distanceKm: $distanceKm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, roomId, targetType, targetId, title, price, distanceKm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoteOptionRow &&
          other.id == this.id &&
          other.roomId == this.roomId &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.title == this.title &&
          other.price == this.price &&
          other.distanceKm == this.distanceKm);
}

class VoteOptionsCompanion extends UpdateCompanion<VoteOptionRow> {
  final Value<String> id;
  final Value<String> roomId;
  final Value<String> targetType;
  final Value<String> targetId;
  final Value<String> title;
  final Value<int?> price;
  final Value<double?> distanceKm;
  final Value<int> rowid;
  const VoteOptionsCompanion({
    this.id = const Value.absent(),
    this.roomId = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.title = const Value.absent(),
    this.price = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoteOptionsCompanion.insert({
    required String id,
    required String roomId,
    required String targetType,
    required String targetId,
    required String title,
    this.price = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       roomId = Value(roomId),
       targetType = Value(targetType),
       targetId = Value(targetId),
       title = Value(title);
  static Insertable<VoteOptionRow> custom({
    Expression<String>? id,
    Expression<String>? roomId,
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<String>? title,
    Expression<int>? price,
    Expression<double>? distanceKm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomId != null) 'room_id': roomId,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (title != null) 'title': title,
      if (price != null) 'price': price,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoteOptionsCompanion copyWith({
    Value<String>? id,
    Value<String>? roomId,
    Value<String>? targetType,
    Value<String>? targetId,
    Value<String>? title,
    Value<int?>? price,
    Value<double?>? distanceKm,
    Value<int>? rowid,
  }) {
    return VoteOptionsCompanion(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      title: title ?? this.title,
      price: price ?? this.price,
      distanceKm: distanceKm ?? this.distanceKm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoteOptionsCompanion(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VoteRecordsTable extends VoteRecords
    with TableInfo<$VoteRecordsTable, VoteRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoteRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vote_rooms (id)',
    ),
  );
  static const VerificationMeta _optionIdMeta = const VerificationMeta(
    'optionId',
  );
  @override
  late final GeneratedColumn<String> optionId = GeneratedColumn<String>(
    'option_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vote_options (id)',
    ),
  );
  static const VerificationMeta _voterNameMeta = const VerificationMeta(
    'voterName',
  );
  @override
  late final GeneratedColumn<String> voterName = GeneratedColumn<String>(
    'voter_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isRejectedMeta = const VerificationMeta(
    'isRejected',
  );
  @override
  late final GeneratedColumn<bool> isRejected = GeneratedColumn<bool>(
    'is_rejected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_rejected" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomId,
    optionId,
    voterName,
    score,
    isRejected,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vote_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoteRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('option_id')) {
      context.handle(
        _optionIdMeta,
        optionId.isAcceptableOrUnknown(data['option_id']!, _optionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_optionIdMeta);
    }
    if (data.containsKey('voter_name')) {
      context.handle(
        _voterNameMeta,
        voterName.isAcceptableOrUnknown(data['voter_name']!, _voterNameMeta),
      );
    } else if (isInserting) {
      context.missing(_voterNameMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('is_rejected')) {
      context.handle(
        _isRejectedMeta,
        isRejected.isAcceptableOrUnknown(data['is_rejected']!, _isRejectedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoteRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoteRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      optionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}option_id'],
      )!,
      voterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voter_name'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score'],
      )!,
      isRejected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_rejected'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VoteRecordsTable createAlias(String alias) {
    return $VoteRecordsTable(attachedDatabase, alias);
  }
}

class VoteRecordRow extends DataClass implements Insertable<VoteRecordRow> {
  final String id;
  final String roomId;
  final String optionId;
  final String voterName;
  final double score;
  final bool isRejected;
  final DateTime createdAt;
  const VoteRecordRow({
    required this.id,
    required this.roomId,
    required this.optionId,
    required this.voterName,
    required this.score,
    required this.isRejected,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['room_id'] = Variable<String>(roomId);
    map['option_id'] = Variable<String>(optionId);
    map['voter_name'] = Variable<String>(voterName);
    map['score'] = Variable<double>(score);
    map['is_rejected'] = Variable<bool>(isRejected);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VoteRecordsCompanion toCompanion(bool nullToAbsent) {
    return VoteRecordsCompanion(
      id: Value(id),
      roomId: Value(roomId),
      optionId: Value(optionId),
      voterName: Value(voterName),
      score: Value(score),
      isRejected: Value(isRejected),
      createdAt: Value(createdAt),
    );
  }

  factory VoteRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoteRecordRow(
      id: serializer.fromJson<String>(json['id']),
      roomId: serializer.fromJson<String>(json['roomId']),
      optionId: serializer.fromJson<String>(json['optionId']),
      voterName: serializer.fromJson<String>(json['voterName']),
      score: serializer.fromJson<double>(json['score']),
      isRejected: serializer.fromJson<bool>(json['isRejected']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'roomId': serializer.toJson<String>(roomId),
      'optionId': serializer.toJson<String>(optionId),
      'voterName': serializer.toJson<String>(voterName),
      'score': serializer.toJson<double>(score),
      'isRejected': serializer.toJson<bool>(isRejected),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  VoteRecordRow copyWith({
    String? id,
    String? roomId,
    String? optionId,
    String? voterName,
    double? score,
    bool? isRejected,
    DateTime? createdAt,
  }) => VoteRecordRow(
    id: id ?? this.id,
    roomId: roomId ?? this.roomId,
    optionId: optionId ?? this.optionId,
    voterName: voterName ?? this.voterName,
    score: score ?? this.score,
    isRejected: isRejected ?? this.isRejected,
    createdAt: createdAt ?? this.createdAt,
  );
  VoteRecordRow copyWithCompanion(VoteRecordsCompanion data) {
    return VoteRecordRow(
      id: data.id.present ? data.id.value : this.id,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      optionId: data.optionId.present ? data.optionId.value : this.optionId,
      voterName: data.voterName.present ? data.voterName.value : this.voterName,
      score: data.score.present ? data.score.value : this.score,
      isRejected: data.isRejected.present
          ? data.isRejected.value
          : this.isRejected,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoteRecordRow(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('optionId: $optionId, ')
          ..write('voterName: $voterName, ')
          ..write('score: $score, ')
          ..write('isRejected: $isRejected, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    roomId,
    optionId,
    voterName,
    score,
    isRejected,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoteRecordRow &&
          other.id == this.id &&
          other.roomId == this.roomId &&
          other.optionId == this.optionId &&
          other.voterName == this.voterName &&
          other.score == this.score &&
          other.isRejected == this.isRejected &&
          other.createdAt == this.createdAt);
}

class VoteRecordsCompanion extends UpdateCompanion<VoteRecordRow> {
  final Value<String> id;
  final Value<String> roomId;
  final Value<String> optionId;
  final Value<String> voterName;
  final Value<double> score;
  final Value<bool> isRejected;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const VoteRecordsCompanion({
    this.id = const Value.absent(),
    this.roomId = const Value.absent(),
    this.optionId = const Value.absent(),
    this.voterName = const Value.absent(),
    this.score = const Value.absent(),
    this.isRejected = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoteRecordsCompanion.insert({
    required String id,
    required String roomId,
    required String optionId,
    required String voterName,
    required double score,
    this.isRejected = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       roomId = Value(roomId),
       optionId = Value(optionId),
       voterName = Value(voterName),
       score = Value(score),
       createdAt = Value(createdAt);
  static Insertable<VoteRecordRow> custom({
    Expression<String>? id,
    Expression<String>? roomId,
    Expression<String>? optionId,
    Expression<String>? voterName,
    Expression<double>? score,
    Expression<bool>? isRejected,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomId != null) 'room_id': roomId,
      if (optionId != null) 'option_id': optionId,
      if (voterName != null) 'voter_name': voterName,
      if (score != null) 'score': score,
      if (isRejected != null) 'is_rejected': isRejected,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoteRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? roomId,
    Value<String>? optionId,
    Value<String>? voterName,
    Value<double>? score,
    Value<bool>? isRejected,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return VoteRecordsCompanion(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      optionId: optionId ?? this.optionId,
      voterName: voterName ?? this.voterName,
      score: score ?? this.score,
      isRejected: isRejected ?? this.isRejected,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (optionId.present) {
      map['option_id'] = Variable<String>(optionId.value);
    }
    if (voterName.present) {
      map['voter_name'] = Variable<String>(voterName.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (isRejected.present) {
      map['is_rejected'] = Variable<bool>(isRejected.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoteRecordsCompanion(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('optionId: $optionId, ')
          ..write('voterName: $voterName, ')
          ..write('score: $score, ')
          ..write('isRejected: $isRejected, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecommendationRejectionsTable extends RecommendationRejections
    with TableInfo<$RecommendationRejectionsTable, RecommendationRejectionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationRejectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rejectedAtMeta = const VerificationMeta(
    'rejectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> rejectedAt = GeneratedColumn<DateTime>(
    'rejected_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    targetType,
    targetId,
    rejectedAt,
    expiresAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendation_rejections';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecommendationRejectionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('rejected_at')) {
      context.handle(
        _rejectedAtMeta,
        rejectedAt.isAcceptableOrUnknown(data['rejected_at']!, _rejectedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_rejectedAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecommendationRejectionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationRejectionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      rejectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}rejected_at'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
    );
  }

  @override
  $RecommendationRejectionsTable createAlias(String alias) {
    return $RecommendationRejectionsTable(attachedDatabase, alias);
  }
}

class RecommendationRejectionRow extends DataClass
    implements Insertable<RecommendationRejectionRow> {
  final String id;
  final String targetType;
  final String targetId;
  final DateTime rejectedAt;
  final DateTime expiresAt;
  const RecommendationRejectionRow({
    required this.id,
    required this.targetType,
    required this.targetId,
    required this.rejectedAt,
    required this.expiresAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<String>(targetId);
    map['rejected_at'] = Variable<DateTime>(rejectedAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  RecommendationRejectionsCompanion toCompanion(bool nullToAbsent) {
    return RecommendationRejectionsCompanion(
      id: Value(id),
      targetType: Value(targetType),
      targetId: Value(targetId),
      rejectedAt: Value(rejectedAt),
      expiresAt: Value(expiresAt),
    );
  }

  factory RecommendationRejectionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationRejectionRow(
      id: serializer.fromJson<String>(json['id']),
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String>(json['targetId']),
      rejectedAt: serializer.fromJson<DateTime>(json['rejectedAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String>(targetId),
      'rejectedAt': serializer.toJson<DateTime>(rejectedAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  RecommendationRejectionRow copyWith({
    String? id,
    String? targetType,
    String? targetId,
    DateTime? rejectedAt,
    DateTime? expiresAt,
  }) => RecommendationRejectionRow(
    id: id ?? this.id,
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    rejectedAt: rejectedAt ?? this.rejectedAt,
    expiresAt: expiresAt ?? this.expiresAt,
  );
  RecommendationRejectionRow copyWithCompanion(
    RecommendationRejectionsCompanion data,
  ) {
    return RecommendationRejectionRow(
      id: data.id.present ? data.id.value : this.id,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      rejectedAt: data.rejectedAt.present
          ? data.rejectedAt.value
          : this.rejectedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationRejectionRow(')
          ..write('id: $id, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('rejectedAt: $rejectedAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, targetType, targetId, rejectedAt, expiresAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationRejectionRow &&
          other.id == this.id &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.rejectedAt == this.rejectedAt &&
          other.expiresAt == this.expiresAt);
}

class RecommendationRejectionsCompanion
    extends UpdateCompanion<RecommendationRejectionRow> {
  final Value<String> id;
  final Value<String> targetType;
  final Value<String> targetId;
  final Value<DateTime> rejectedAt;
  final Value<DateTime> expiresAt;
  final Value<int> rowid;
  const RecommendationRejectionsCompanion({
    this.id = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.rejectedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecommendationRejectionsCompanion.insert({
    required String id,
    required String targetType,
    required String targetId,
    required DateTime rejectedAt,
    required DateTime expiresAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       targetType = Value(targetType),
       targetId = Value(targetId),
       rejectedAt = Value(rejectedAt),
       expiresAt = Value(expiresAt);
  static Insertable<RecommendationRejectionRow> custom({
    Expression<String>? id,
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<DateTime>? rejectedAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (rejectedAt != null) 'rejected_at': rejectedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecommendationRejectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? targetType,
    Value<String>? targetId,
    Value<DateTime>? rejectedAt,
    Value<DateTime>? expiresAt,
    Value<int>? rowid,
  }) {
    return RecommendationRejectionsCompanion(
      id: id ?? this.id,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      rejectedAt: rejectedAt ?? this.rejectedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (rejectedAt.present) {
      map['rejected_at'] = Variable<DateTime>(rejectedAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationRejectionsCompanion(')
          ..write('id: $id, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('rejectedAt: $rejectedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CloudSyncLogsTable extends CloudSyncLogs
    with TableInfo<$CloudSyncLogsTable, CloudSyncLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CloudSyncLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _objectTypeMeta = const VerificationMeta(
    'objectType',
  );
  @override
  late final GeneratedColumn<String> objectType = GeneratedColumn<String>(
    'object_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _objectIdMeta = const VerificationMeta(
    'objectId',
  );
  @override
  late final GeneratedColumn<String> objectId = GeneratedColumn<String>(
    'object_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorTypeMeta = const VerificationMeta(
    'errorType',
  );
  @override
  late final GeneratedColumn<String> errorType = GeneratedColumn<String>(
    'error_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conflictStrategyMeta = const VerificationMeta(
    'conflictStrategy',
  );
  @override
  late final GeneratedColumn<String> conflictStrategy = GeneratedColumn<String>(
    'conflict_strategy',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    operation,
    status,
    scope,
    objectType,
    objectId,
    errorType,
    message,
    conflictStrategy,
    retryCount,
    startedAt,
    finishedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cloud_sync_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<CloudSyncLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    }
    if (data.containsKey('object_type')) {
      context.handle(
        _objectTypeMeta,
        objectType.isAcceptableOrUnknown(data['object_type']!, _objectTypeMeta),
      );
    }
    if (data.containsKey('object_id')) {
      context.handle(
        _objectIdMeta,
        objectId.isAcceptableOrUnknown(data['object_id']!, _objectIdMeta),
      );
    }
    if (data.containsKey('error_type')) {
      context.handle(
        _errorTypeMeta,
        errorType.isAcceptableOrUnknown(data['error_type']!, _errorTypeMeta),
      );
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('conflict_strategy')) {
      context.handle(
        _conflictStrategyMeta,
        conflictStrategy.isAcceptableOrUnknown(
          data['conflict_strategy']!,
          _conflictStrategyMeta,
        ),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CloudSyncLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CloudSyncLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      ),
      objectType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}object_type'],
      ),
      objectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}object_id'],
      ),
      errorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_type'],
      ),
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      conflictStrategy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conflict_strategy'],
      ),
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finished_at'],
      ),
    );
  }

  @override
  $CloudSyncLogsTable createAlias(String alias) {
    return $CloudSyncLogsTable(attachedDatabase, alias);
  }
}

class CloudSyncLogRow extends DataClass implements Insertable<CloudSyncLogRow> {
  final String id;
  final String operation;
  final String status;
  final String? scope;
  final String? objectType;
  final String? objectId;
  final String? errorType;
  final String message;
  final String? conflictStrategy;
  final int retryCount;
  final DateTime startedAt;
  final DateTime? finishedAt;
  const CloudSyncLogRow({
    required this.id,
    required this.operation,
    required this.status,
    this.scope,
    this.objectType,
    this.objectId,
    this.errorType,
    required this.message,
    this.conflictStrategy,
    required this.retryCount,
    required this.startedAt,
    this.finishedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation'] = Variable<String>(operation);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || scope != null) {
      map['scope'] = Variable<String>(scope);
    }
    if (!nullToAbsent || objectType != null) {
      map['object_type'] = Variable<String>(objectType);
    }
    if (!nullToAbsent || objectId != null) {
      map['object_id'] = Variable<String>(objectId);
    }
    if (!nullToAbsent || errorType != null) {
      map['error_type'] = Variable<String>(errorType);
    }
    map['message'] = Variable<String>(message);
    if (!nullToAbsent || conflictStrategy != null) {
      map['conflict_strategy'] = Variable<String>(conflictStrategy);
    }
    map['retry_count'] = Variable<int>(retryCount);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    return map;
  }

  CloudSyncLogsCompanion toCompanion(bool nullToAbsent) {
    return CloudSyncLogsCompanion(
      id: Value(id),
      operation: Value(operation),
      status: Value(status),
      scope: scope == null && nullToAbsent
          ? const Value.absent()
          : Value(scope),
      objectType: objectType == null && nullToAbsent
          ? const Value.absent()
          : Value(objectType),
      objectId: objectId == null && nullToAbsent
          ? const Value.absent()
          : Value(objectId),
      errorType: errorType == null && nullToAbsent
          ? const Value.absent()
          : Value(errorType),
      message: Value(message),
      conflictStrategy: conflictStrategy == null && nullToAbsent
          ? const Value.absent()
          : Value(conflictStrategy),
      retryCount: Value(retryCount),
      startedAt: Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
    );
  }

  factory CloudSyncLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CloudSyncLogRow(
      id: serializer.fromJson<String>(json['id']),
      operation: serializer.fromJson<String>(json['operation']),
      status: serializer.fromJson<String>(json['status']),
      scope: serializer.fromJson<String?>(json['scope']),
      objectType: serializer.fromJson<String?>(json['objectType']),
      objectId: serializer.fromJson<String?>(json['objectId']),
      errorType: serializer.fromJson<String?>(json['errorType']),
      message: serializer.fromJson<String>(json['message']),
      conflictStrategy: serializer.fromJson<String?>(json['conflictStrategy']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operation': serializer.toJson<String>(operation),
      'status': serializer.toJson<String>(status),
      'scope': serializer.toJson<String?>(scope),
      'objectType': serializer.toJson<String?>(objectType),
      'objectId': serializer.toJson<String?>(objectId),
      'errorType': serializer.toJson<String?>(errorType),
      'message': serializer.toJson<String>(message),
      'conflictStrategy': serializer.toJson<String?>(conflictStrategy),
      'retryCount': serializer.toJson<int>(retryCount),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
    };
  }

  CloudSyncLogRow copyWith({
    String? id,
    String? operation,
    String? status,
    Value<String?> scope = const Value.absent(),
    Value<String?> objectType = const Value.absent(),
    Value<String?> objectId = const Value.absent(),
    Value<String?> errorType = const Value.absent(),
    String? message,
    Value<String?> conflictStrategy = const Value.absent(),
    int? retryCount,
    DateTime? startedAt,
    Value<DateTime?> finishedAt = const Value.absent(),
  }) => CloudSyncLogRow(
    id: id ?? this.id,
    operation: operation ?? this.operation,
    status: status ?? this.status,
    scope: scope.present ? scope.value : this.scope,
    objectType: objectType.present ? objectType.value : this.objectType,
    objectId: objectId.present ? objectId.value : this.objectId,
    errorType: errorType.present ? errorType.value : this.errorType,
    message: message ?? this.message,
    conflictStrategy: conflictStrategy.present
        ? conflictStrategy.value
        : this.conflictStrategy,
    retryCount: retryCount ?? this.retryCount,
    startedAt: startedAt ?? this.startedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
  );
  CloudSyncLogRow copyWithCompanion(CloudSyncLogsCompanion data) {
    return CloudSyncLogRow(
      id: data.id.present ? data.id.value : this.id,
      operation: data.operation.present ? data.operation.value : this.operation,
      status: data.status.present ? data.status.value : this.status,
      scope: data.scope.present ? data.scope.value : this.scope,
      objectType: data.objectType.present
          ? data.objectType.value
          : this.objectType,
      objectId: data.objectId.present ? data.objectId.value : this.objectId,
      errorType: data.errorType.present ? data.errorType.value : this.errorType,
      message: data.message.present ? data.message.value : this.message,
      conflictStrategy: data.conflictStrategy.present
          ? data.conflictStrategy.value
          : this.conflictStrategy,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CloudSyncLogRow(')
          ..write('id: $id, ')
          ..write('operation: $operation, ')
          ..write('status: $status, ')
          ..write('scope: $scope, ')
          ..write('objectType: $objectType, ')
          ..write('objectId: $objectId, ')
          ..write('errorType: $errorType, ')
          ..write('message: $message, ')
          ..write('conflictStrategy: $conflictStrategy, ')
          ..write('retryCount: $retryCount, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operation,
    status,
    scope,
    objectType,
    objectId,
    errorType,
    message,
    conflictStrategy,
    retryCount,
    startedAt,
    finishedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CloudSyncLogRow &&
          other.id == this.id &&
          other.operation == this.operation &&
          other.status == this.status &&
          other.scope == this.scope &&
          other.objectType == this.objectType &&
          other.objectId == this.objectId &&
          other.errorType == this.errorType &&
          other.message == this.message &&
          other.conflictStrategy == this.conflictStrategy &&
          other.retryCount == this.retryCount &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt);
}

class CloudSyncLogsCompanion extends UpdateCompanion<CloudSyncLogRow> {
  final Value<String> id;
  final Value<String> operation;
  final Value<String> status;
  final Value<String?> scope;
  final Value<String?> objectType;
  final Value<String?> objectId;
  final Value<String?> errorType;
  final Value<String> message;
  final Value<String?> conflictStrategy;
  final Value<int> retryCount;
  final Value<DateTime> startedAt;
  final Value<DateTime?> finishedAt;
  final Value<int> rowid;
  const CloudSyncLogsCompanion({
    this.id = const Value.absent(),
    this.operation = const Value.absent(),
    this.status = const Value.absent(),
    this.scope = const Value.absent(),
    this.objectType = const Value.absent(),
    this.objectId = const Value.absent(),
    this.errorType = const Value.absent(),
    this.message = const Value.absent(),
    this.conflictStrategy = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CloudSyncLogsCompanion.insert({
    required String id,
    required String operation,
    required String status,
    this.scope = const Value.absent(),
    this.objectType = const Value.absent(),
    this.objectId = const Value.absent(),
    this.errorType = const Value.absent(),
    required String message,
    this.conflictStrategy = const Value.absent(),
    this.retryCount = const Value.absent(),
    required DateTime startedAt,
    this.finishedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operation = Value(operation),
       status = Value(status),
       message = Value(message),
       startedAt = Value(startedAt);
  static Insertable<CloudSyncLogRow> custom({
    Expression<String>? id,
    Expression<String>? operation,
    Expression<String>? status,
    Expression<String>? scope,
    Expression<String>? objectType,
    Expression<String>? objectId,
    Expression<String>? errorType,
    Expression<String>? message,
    Expression<String>? conflictStrategy,
    Expression<int>? retryCount,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? finishedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
      if (scope != null) 'scope': scope,
      if (objectType != null) 'object_type': objectType,
      if (objectId != null) 'object_id': objectId,
      if (errorType != null) 'error_type': errorType,
      if (message != null) 'message': message,
      if (conflictStrategy != null) 'conflict_strategy': conflictStrategy,
      if (retryCount != null) 'retry_count': retryCount,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CloudSyncLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? operation,
    Value<String>? status,
    Value<String?>? scope,
    Value<String?>? objectType,
    Value<String?>? objectId,
    Value<String?>? errorType,
    Value<String>? message,
    Value<String?>? conflictStrategy,
    Value<int>? retryCount,
    Value<DateTime>? startedAt,
    Value<DateTime?>? finishedAt,
    Value<int>? rowid,
  }) {
    return CloudSyncLogsCompanion(
      id: id ?? this.id,
      operation: operation ?? this.operation,
      status: status ?? this.status,
      scope: scope ?? this.scope,
      objectType: objectType ?? this.objectType,
      objectId: objectId ?? this.objectId,
      errorType: errorType ?? this.errorType,
      message: message ?? this.message,
      conflictStrategy: conflictStrategy ?? this.conflictStrategy,
      retryCount: retryCount ?? this.retryCount,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (objectType.present) {
      map['object_type'] = Variable<String>(objectType.value);
    }
    if (objectId.present) {
      map['object_id'] = Variable<String>(objectId.value);
    }
    if (errorType.present) {
      map['error_type'] = Variable<String>(errorType.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (conflictStrategy.present) {
      map['conflict_strategy'] = Variable<String>(conflictStrategy.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CloudSyncLogsCompanion(')
          ..write('id: $id, ')
          ..write('operation: $operation, ')
          ..write('status: $status, ')
          ..write('scope: $scope, ')
          ..write('objectType: $objectType, ')
          ..write('objectId: $objectId, ')
          ..write('errorType: $errorType, ')
          ..write('message: $message, ')
          ..write('conflictStrategy: $conflictStrategy, ')
          ..write('retryCount: $retryCount, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CloudConflictsTable extends CloudConflicts
    with TableInfo<$CloudConflictsTable, CloudConflictRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CloudConflictsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _objectTypeMeta = const VerificationMeta(
    'objectType',
  );
  @override
  late final GeneratedColumn<String> objectType = GeneratedColumn<String>(
    'object_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _objectIdMeta = const VerificationMeta(
    'objectId',
  );
  @override
  late final GeneratedColumn<String> objectId = GeneratedColumn<String>(
    'object_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldNameMeta = const VerificationMeta(
    'fieldName',
  );
  @override
  late final GeneratedColumn<String> fieldName = GeneratedColumn<String>(
    'field_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localPayloadJsonMeta = const VerificationMeta(
    'localPayloadJson',
  );
  @override
  late final GeneratedColumn<String> localPayloadJson = GeneratedColumn<String>(
    'local_payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remotePayloadJsonMeta = const VerificationMeta(
    'remotePayloadJson',
  );
  @override
  late final GeneratedColumn<String> remotePayloadJson =
      GeneratedColumn<String>(
        'remote_payload_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('open'),
  );
  static const VerificationMeta _resolutionMeta = const VerificationMeta(
    'resolution',
  );
  @override
  late final GeneratedColumn<String> resolution = GeneratedColumn<String>(
    'resolution',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detectedAtMeta = const VerificationMeta(
    'detectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> detectedAt = GeneratedColumn<DateTime>(
    'detected_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
    'resolved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    objectType,
    objectId,
    fieldName,
    localPayloadJson,
    remotePayloadJson,
    status,
    resolution,
    detectedAt,
    resolvedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cloud_conflicts';
  @override
  VerificationContext validateIntegrity(
    Insertable<CloudConflictRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('object_type')) {
      context.handle(
        _objectTypeMeta,
        objectType.isAcceptableOrUnknown(data['object_type']!, _objectTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_objectTypeMeta);
    }
    if (data.containsKey('object_id')) {
      context.handle(
        _objectIdMeta,
        objectId.isAcceptableOrUnknown(data['object_id']!, _objectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_objectIdMeta);
    }
    if (data.containsKey('field_name')) {
      context.handle(
        _fieldNameMeta,
        fieldName.isAcceptableOrUnknown(data['field_name']!, _fieldNameMeta),
      );
    }
    if (data.containsKey('local_payload_json')) {
      context.handle(
        _localPayloadJsonMeta,
        localPayloadJson.isAcceptableOrUnknown(
          data['local_payload_json']!,
          _localPayloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localPayloadJsonMeta);
    }
    if (data.containsKey('remote_payload_json')) {
      context.handle(
        _remotePayloadJsonMeta,
        remotePayloadJson.isAcceptableOrUnknown(
          data['remote_payload_json']!,
          _remotePayloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remotePayloadJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('resolution')) {
      context.handle(
        _resolutionMeta,
        resolution.isAcceptableOrUnknown(data['resolution']!, _resolutionMeta),
      );
    }
    if (data.containsKey('detected_at')) {
      context.handle(
        _detectedAtMeta,
        detectedAt.isAcceptableOrUnknown(data['detected_at']!, _detectedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_detectedAtMeta);
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CloudConflictRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CloudConflictRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      objectType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}object_type'],
      )!,
      objectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}object_id'],
      )!,
      fieldName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_name'],
      ),
      localPayloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_payload_json'],
      )!,
      remotePayloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_payload_json'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      resolution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolution'],
      ),
      detectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}detected_at'],
      )!,
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at'],
      ),
    );
  }

  @override
  $CloudConflictsTable createAlias(String alias) {
    return $CloudConflictsTable(attachedDatabase, alias);
  }
}

class CloudConflictRow extends DataClass
    implements Insertable<CloudConflictRow> {
  final String id;
  final String objectType;
  final String objectId;
  final String? fieldName;
  final String localPayloadJson;
  final String remotePayloadJson;
  final String status;
  final String? resolution;
  final DateTime detectedAt;
  final DateTime? resolvedAt;
  const CloudConflictRow({
    required this.id,
    required this.objectType,
    required this.objectId,
    this.fieldName,
    required this.localPayloadJson,
    required this.remotePayloadJson,
    required this.status,
    this.resolution,
    required this.detectedAt,
    this.resolvedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['object_type'] = Variable<String>(objectType);
    map['object_id'] = Variable<String>(objectId);
    if (!nullToAbsent || fieldName != null) {
      map['field_name'] = Variable<String>(fieldName);
    }
    map['local_payload_json'] = Variable<String>(localPayloadJson);
    map['remote_payload_json'] = Variable<String>(remotePayloadJson);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || resolution != null) {
      map['resolution'] = Variable<String>(resolution);
    }
    map['detected_at'] = Variable<DateTime>(detectedAt);
    if (!nullToAbsent || resolvedAt != null) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt);
    }
    return map;
  }

  CloudConflictsCompanion toCompanion(bool nullToAbsent) {
    return CloudConflictsCompanion(
      id: Value(id),
      objectType: Value(objectType),
      objectId: Value(objectId),
      fieldName: fieldName == null && nullToAbsent
          ? const Value.absent()
          : Value(fieldName),
      localPayloadJson: Value(localPayloadJson),
      remotePayloadJson: Value(remotePayloadJson),
      status: Value(status),
      resolution: resolution == null && nullToAbsent
          ? const Value.absent()
          : Value(resolution),
      detectedAt: Value(detectedAt),
      resolvedAt: resolvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAt),
    );
  }

  factory CloudConflictRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CloudConflictRow(
      id: serializer.fromJson<String>(json['id']),
      objectType: serializer.fromJson<String>(json['objectType']),
      objectId: serializer.fromJson<String>(json['objectId']),
      fieldName: serializer.fromJson<String?>(json['fieldName']),
      localPayloadJson: serializer.fromJson<String>(json['localPayloadJson']),
      remotePayloadJson: serializer.fromJson<String>(json['remotePayloadJson']),
      status: serializer.fromJson<String>(json['status']),
      resolution: serializer.fromJson<String?>(json['resolution']),
      detectedAt: serializer.fromJson<DateTime>(json['detectedAt']),
      resolvedAt: serializer.fromJson<DateTime?>(json['resolvedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'objectType': serializer.toJson<String>(objectType),
      'objectId': serializer.toJson<String>(objectId),
      'fieldName': serializer.toJson<String?>(fieldName),
      'localPayloadJson': serializer.toJson<String>(localPayloadJson),
      'remotePayloadJson': serializer.toJson<String>(remotePayloadJson),
      'status': serializer.toJson<String>(status),
      'resolution': serializer.toJson<String?>(resolution),
      'detectedAt': serializer.toJson<DateTime>(detectedAt),
      'resolvedAt': serializer.toJson<DateTime?>(resolvedAt),
    };
  }

  CloudConflictRow copyWith({
    String? id,
    String? objectType,
    String? objectId,
    Value<String?> fieldName = const Value.absent(),
    String? localPayloadJson,
    String? remotePayloadJson,
    String? status,
    Value<String?> resolution = const Value.absent(),
    DateTime? detectedAt,
    Value<DateTime?> resolvedAt = const Value.absent(),
  }) => CloudConflictRow(
    id: id ?? this.id,
    objectType: objectType ?? this.objectType,
    objectId: objectId ?? this.objectId,
    fieldName: fieldName.present ? fieldName.value : this.fieldName,
    localPayloadJson: localPayloadJson ?? this.localPayloadJson,
    remotePayloadJson: remotePayloadJson ?? this.remotePayloadJson,
    status: status ?? this.status,
    resolution: resolution.present ? resolution.value : this.resolution,
    detectedAt: detectedAt ?? this.detectedAt,
    resolvedAt: resolvedAt.present ? resolvedAt.value : this.resolvedAt,
  );
  CloudConflictRow copyWithCompanion(CloudConflictsCompanion data) {
    return CloudConflictRow(
      id: data.id.present ? data.id.value : this.id,
      objectType: data.objectType.present
          ? data.objectType.value
          : this.objectType,
      objectId: data.objectId.present ? data.objectId.value : this.objectId,
      fieldName: data.fieldName.present ? data.fieldName.value : this.fieldName,
      localPayloadJson: data.localPayloadJson.present
          ? data.localPayloadJson.value
          : this.localPayloadJson,
      remotePayloadJson: data.remotePayloadJson.present
          ? data.remotePayloadJson.value
          : this.remotePayloadJson,
      status: data.status.present ? data.status.value : this.status,
      resolution: data.resolution.present
          ? data.resolution.value
          : this.resolution,
      detectedAt: data.detectedAt.present
          ? data.detectedAt.value
          : this.detectedAt,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CloudConflictRow(')
          ..write('id: $id, ')
          ..write('objectType: $objectType, ')
          ..write('objectId: $objectId, ')
          ..write('fieldName: $fieldName, ')
          ..write('localPayloadJson: $localPayloadJson, ')
          ..write('remotePayloadJson: $remotePayloadJson, ')
          ..write('status: $status, ')
          ..write('resolution: $resolution, ')
          ..write('detectedAt: $detectedAt, ')
          ..write('resolvedAt: $resolvedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    objectType,
    objectId,
    fieldName,
    localPayloadJson,
    remotePayloadJson,
    status,
    resolution,
    detectedAt,
    resolvedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CloudConflictRow &&
          other.id == this.id &&
          other.objectType == this.objectType &&
          other.objectId == this.objectId &&
          other.fieldName == this.fieldName &&
          other.localPayloadJson == this.localPayloadJson &&
          other.remotePayloadJson == this.remotePayloadJson &&
          other.status == this.status &&
          other.resolution == this.resolution &&
          other.detectedAt == this.detectedAt &&
          other.resolvedAt == this.resolvedAt);
}

class CloudConflictsCompanion extends UpdateCompanion<CloudConflictRow> {
  final Value<String> id;
  final Value<String> objectType;
  final Value<String> objectId;
  final Value<String?> fieldName;
  final Value<String> localPayloadJson;
  final Value<String> remotePayloadJson;
  final Value<String> status;
  final Value<String?> resolution;
  final Value<DateTime> detectedAt;
  final Value<DateTime?> resolvedAt;
  final Value<int> rowid;
  const CloudConflictsCompanion({
    this.id = const Value.absent(),
    this.objectType = const Value.absent(),
    this.objectId = const Value.absent(),
    this.fieldName = const Value.absent(),
    this.localPayloadJson = const Value.absent(),
    this.remotePayloadJson = const Value.absent(),
    this.status = const Value.absent(),
    this.resolution = const Value.absent(),
    this.detectedAt = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CloudConflictsCompanion.insert({
    required String id,
    required String objectType,
    required String objectId,
    this.fieldName = const Value.absent(),
    required String localPayloadJson,
    required String remotePayloadJson,
    this.status = const Value.absent(),
    this.resolution = const Value.absent(),
    required DateTime detectedAt,
    this.resolvedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       objectType = Value(objectType),
       objectId = Value(objectId),
       localPayloadJson = Value(localPayloadJson),
       remotePayloadJson = Value(remotePayloadJson),
       detectedAt = Value(detectedAt);
  static Insertable<CloudConflictRow> custom({
    Expression<String>? id,
    Expression<String>? objectType,
    Expression<String>? objectId,
    Expression<String>? fieldName,
    Expression<String>? localPayloadJson,
    Expression<String>? remotePayloadJson,
    Expression<String>? status,
    Expression<String>? resolution,
    Expression<DateTime>? detectedAt,
    Expression<DateTime>? resolvedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (objectType != null) 'object_type': objectType,
      if (objectId != null) 'object_id': objectId,
      if (fieldName != null) 'field_name': fieldName,
      if (localPayloadJson != null) 'local_payload_json': localPayloadJson,
      if (remotePayloadJson != null) 'remote_payload_json': remotePayloadJson,
      if (status != null) 'status': status,
      if (resolution != null) 'resolution': resolution,
      if (detectedAt != null) 'detected_at': detectedAt,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CloudConflictsCompanion copyWith({
    Value<String>? id,
    Value<String>? objectType,
    Value<String>? objectId,
    Value<String?>? fieldName,
    Value<String>? localPayloadJson,
    Value<String>? remotePayloadJson,
    Value<String>? status,
    Value<String?>? resolution,
    Value<DateTime>? detectedAt,
    Value<DateTime?>? resolvedAt,
    Value<int>? rowid,
  }) {
    return CloudConflictsCompanion(
      id: id ?? this.id,
      objectType: objectType ?? this.objectType,
      objectId: objectId ?? this.objectId,
      fieldName: fieldName ?? this.fieldName,
      localPayloadJson: localPayloadJson ?? this.localPayloadJson,
      remotePayloadJson: remotePayloadJson ?? this.remotePayloadJson,
      status: status ?? this.status,
      resolution: resolution ?? this.resolution,
      detectedAt: detectedAt ?? this.detectedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (objectType.present) {
      map['object_type'] = Variable<String>(objectType.value);
    }
    if (objectId.present) {
      map['object_id'] = Variable<String>(objectId.value);
    }
    if (fieldName.present) {
      map['field_name'] = Variable<String>(fieldName.value);
    }
    if (localPayloadJson.present) {
      map['local_payload_json'] = Variable<String>(localPayloadJson.value);
    }
    if (remotePayloadJson.present) {
      map['remote_payload_json'] = Variable<String>(remotePayloadJson.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (resolution.present) {
      map['resolution'] = Variable<String>(resolution.value);
    }
    if (detectedAt.present) {
      map['detected_at'] = Variable<DateTime>(detectedAt.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CloudConflictsCompanion(')
          ..write('id: $id, ')
          ..write('objectType: $objectType, ')
          ..write('objectId: $objectId, ')
          ..write('fieldName: $fieldName, ')
          ..write('localPayloadJson: $localPayloadJson, ')
          ..write('remotePayloadJson: $remotePayloadJson, ')
          ..write('status: $status, ')
          ..write('resolution: $resolution, ')
          ..write('detectedAt: $detectedAt, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PreferenceSignalsTable extends PreferenceSignals
    with TableInfo<$PreferenceSignalsTable, PreferenceSignalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PreferenceSignalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deltaMeta = const VerificationMeta('delta');
  @override
  late final GeneratedColumn<double> delta = GeneratedColumn<double>(
    'delta',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealRecordIdMeta = const VerificationMeta(
    'mealRecordId',
  );
  @override
  late final GeneratedColumn<String> mealRecordId = GeneratedColumn<String>(
    'meal_record_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_records (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    targetType,
    targetId,
    tag,
    delta,
    reason,
    mealRecordId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preference_signals';
  @override
  VerificationContext validateIntegrity(
    Insertable<PreferenceSignalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    }
    if (data.containsKey('delta')) {
      context.handle(
        _deltaMeta,
        delta.isAcceptableOrUnknown(data['delta']!, _deltaMeta),
      );
    } else if (isInserting) {
      context.missing(_deltaMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('meal_record_id')) {
      context.handle(
        _mealRecordIdMeta,
        mealRecordId.isAcceptableOrUnknown(
          data['meal_record_id']!,
          _mealRecordIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PreferenceSignalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PreferenceSignalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      ),
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      ),
      delta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}delta'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      mealRecordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_record_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PreferenceSignalsTable createAlias(String alias) {
    return $PreferenceSignalsTable(attachedDatabase, alias);
  }
}

class PreferenceSignalRow extends DataClass
    implements Insertable<PreferenceSignalRow> {
  final String id;
  final String targetType;
  final String? targetId;
  final String? tag;
  final double delta;
  final String reason;
  final String? mealRecordId;
  final DateTime createdAt;
  const PreferenceSignalRow({
    required this.id,
    required this.targetType,
    this.targetId,
    this.tag,
    required this.delta,
    required this.reason,
    this.mealRecordId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['target_type'] = Variable<String>(targetType);
    if (!nullToAbsent || targetId != null) {
      map['target_id'] = Variable<String>(targetId);
    }
    if (!nullToAbsent || tag != null) {
      map['tag'] = Variable<String>(tag);
    }
    map['delta'] = Variable<double>(delta);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || mealRecordId != null) {
      map['meal_record_id'] = Variable<String>(mealRecordId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PreferenceSignalsCompanion toCompanion(bool nullToAbsent) {
    return PreferenceSignalsCompanion(
      id: Value(id),
      targetType: Value(targetType),
      targetId: targetId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetId),
      tag: tag == null && nullToAbsent ? const Value.absent() : Value(tag),
      delta: Value(delta),
      reason: Value(reason),
      mealRecordId: mealRecordId == null && nullToAbsent
          ? const Value.absent()
          : Value(mealRecordId),
      createdAt: Value(createdAt),
    );
  }

  factory PreferenceSignalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PreferenceSignalRow(
      id: serializer.fromJson<String>(json['id']),
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String?>(json['targetId']),
      tag: serializer.fromJson<String?>(json['tag']),
      delta: serializer.fromJson<double>(json['delta']),
      reason: serializer.fromJson<String>(json['reason']),
      mealRecordId: serializer.fromJson<String?>(json['mealRecordId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String?>(targetId),
      'tag': serializer.toJson<String?>(tag),
      'delta': serializer.toJson<double>(delta),
      'reason': serializer.toJson<String>(reason),
      'mealRecordId': serializer.toJson<String?>(mealRecordId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PreferenceSignalRow copyWith({
    String? id,
    String? targetType,
    Value<String?> targetId = const Value.absent(),
    Value<String?> tag = const Value.absent(),
    double? delta,
    String? reason,
    Value<String?> mealRecordId = const Value.absent(),
    DateTime? createdAt,
  }) => PreferenceSignalRow(
    id: id ?? this.id,
    targetType: targetType ?? this.targetType,
    targetId: targetId.present ? targetId.value : this.targetId,
    tag: tag.present ? tag.value : this.tag,
    delta: delta ?? this.delta,
    reason: reason ?? this.reason,
    mealRecordId: mealRecordId.present ? mealRecordId.value : this.mealRecordId,
    createdAt: createdAt ?? this.createdAt,
  );
  PreferenceSignalRow copyWithCompanion(PreferenceSignalsCompanion data) {
    return PreferenceSignalRow(
      id: data.id.present ? data.id.value : this.id,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      tag: data.tag.present ? data.tag.value : this.tag,
      delta: data.delta.present ? data.delta.value : this.delta,
      reason: data.reason.present ? data.reason.value : this.reason,
      mealRecordId: data.mealRecordId.present
          ? data.mealRecordId.value
          : this.mealRecordId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PreferenceSignalRow(')
          ..write('id: $id, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('tag: $tag, ')
          ..write('delta: $delta, ')
          ..write('reason: $reason, ')
          ..write('mealRecordId: $mealRecordId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    targetType,
    targetId,
    tag,
    delta,
    reason,
    mealRecordId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PreferenceSignalRow &&
          other.id == this.id &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.tag == this.tag &&
          other.delta == this.delta &&
          other.reason == this.reason &&
          other.mealRecordId == this.mealRecordId &&
          other.createdAt == this.createdAt);
}

class PreferenceSignalsCompanion extends UpdateCompanion<PreferenceSignalRow> {
  final Value<String> id;
  final Value<String> targetType;
  final Value<String?> targetId;
  final Value<String?> tag;
  final Value<double> delta;
  final Value<String> reason;
  final Value<String?> mealRecordId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PreferenceSignalsCompanion({
    this.id = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.tag = const Value.absent(),
    this.delta = const Value.absent(),
    this.reason = const Value.absent(),
    this.mealRecordId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PreferenceSignalsCompanion.insert({
    required String id,
    required String targetType,
    this.targetId = const Value.absent(),
    this.tag = const Value.absent(),
    required double delta,
    required String reason,
    this.mealRecordId = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       targetType = Value(targetType),
       delta = Value(delta),
       reason = Value(reason),
       createdAt = Value(createdAt);
  static Insertable<PreferenceSignalRow> custom({
    Expression<String>? id,
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<String>? tag,
    Expression<double>? delta,
    Expression<String>? reason,
    Expression<String>? mealRecordId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (tag != null) 'tag': tag,
      if (delta != null) 'delta': delta,
      if (reason != null) 'reason': reason,
      if (mealRecordId != null) 'meal_record_id': mealRecordId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PreferenceSignalsCompanion copyWith({
    Value<String>? id,
    Value<String>? targetType,
    Value<String?>? targetId,
    Value<String?>? tag,
    Value<double>? delta,
    Value<String>? reason,
    Value<String?>? mealRecordId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PreferenceSignalsCompanion(
      id: id ?? this.id,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      tag: tag ?? this.tag,
      delta: delta ?? this.delta,
      reason: reason ?? this.reason,
      mealRecordId: mealRecordId ?? this.mealRecordId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (delta.present) {
      map['delta'] = Variable<double>(delta.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (mealRecordId.present) {
      map['meal_record_id'] = Variable<String>(mealRecordId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PreferenceSignalsCompanion(')
          ..write('id: $id, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('tag: $tag, ')
          ..write('delta: $delta, ')
          ..write('reason: $reason, ')
          ..write('mealRecordId: $mealRecordId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RestaurantsTable restaurants = $RestaurantsTable(this);
  late final $FoodItemsTable foodItems = $FoodItemsTable(this);
  late final $MealRecordsTable mealRecords = $MealRecordsTable(this);
  late final $UserPreferencesTable userPreferences = $UserPreferencesTable(
    this,
  );
  late final $VoteRoomsTable voteRooms = $VoteRoomsTable(this);
  late final $VoteOptionsTable voteOptions = $VoteOptionsTable(this);
  late final $VoteRecordsTable voteRecords = $VoteRecordsTable(this);
  late final $RecommendationRejectionsTable recommendationRejections =
      $RecommendationRejectionsTable(this);
  late final $CloudSyncLogsTable cloudSyncLogs = $CloudSyncLogsTable(this);
  late final $CloudConflictsTable cloudConflicts = $CloudConflictsTable(this);
  late final $PreferenceSignalsTable preferenceSignals =
      $PreferenceSignalsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    restaurants,
    foodItems,
    mealRecords,
    userPreferences,
    voteRooms,
    voteOptions,
    voteRecords,
    recommendationRejections,
    cloudSyncLogs,
    cloudConflicts,
    preferenceSignals,
  ];
}

typedef $$RestaurantsTableCreateCompanionBuilder =
    RestaurantsCompanion Function({
      required String id,
      Value<String?> ownerId,
      required String name,
      required String category,
      Value<int?> averagePrice,
      Value<String?> address,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> tagsJson,
      Value<String> supportedModesJson,
      Value<String?> source,
      Value<String?> sourcePoiId,
      Value<DateTime?> sourceUpdatedAt,
      Value<double?> externalRating,
      Value<String?> openingHoursJson,
      Value<String?> phone,
      Value<String?> imageUrl,
      Value<String?> rawJson,
      Value<String?> meituanShopId,
      Value<String?> meituanDeepLink,
      Value<String?> meituanWebUrl,
      Value<DateTime?> meituanVerifiedAt,
      Value<String> platformStatus,
      Value<bool> isBlocked,
      Value<bool> isLowPriority,
      Value<String?> remoteId,
      Value<DateTime?> syncedAt,
      Value<DateTime?> deletedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$RestaurantsTableUpdateCompanionBuilder =
    RestaurantsCompanion Function({
      Value<String> id,
      Value<String?> ownerId,
      Value<String> name,
      Value<String> category,
      Value<int?> averagePrice,
      Value<String?> address,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> tagsJson,
      Value<String> supportedModesJson,
      Value<String?> source,
      Value<String?> sourcePoiId,
      Value<DateTime?> sourceUpdatedAt,
      Value<double?> externalRating,
      Value<String?> openingHoursJson,
      Value<String?> phone,
      Value<String?> imageUrl,
      Value<String?> rawJson,
      Value<String?> meituanShopId,
      Value<String?> meituanDeepLink,
      Value<String?> meituanWebUrl,
      Value<DateTime?> meituanVerifiedAt,
      Value<String> platformStatus,
      Value<bool> isBlocked,
      Value<bool> isLowPriority,
      Value<String?> remoteId,
      Value<DateTime?> syncedAt,
      Value<DateTime?> deletedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$RestaurantsTableReferences
    extends BaseReferences<_$AppDatabase, $RestaurantsTable, RestaurantRow> {
  $$RestaurantsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FoodItemsTable, List<FoodItemRow>>
  _foodItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.foodItems,
    aliasName: $_aliasNameGenerator(
      db.restaurants.id,
      db.foodItems.restaurantId,
    ),
  );

  $$FoodItemsTableProcessedTableManager get foodItemsRefs {
    final manager = $$FoodItemsTableTableManager(
      $_db,
      $_db.foodItems,
    ).filter((f) => f.restaurantId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_foodItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MealRecordsTable, List<MealRecordRow>>
  _mealRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealRecords,
    aliasName: $_aliasNameGenerator(
      db.restaurants.id,
      db.mealRecords.restaurantId,
    ),
  );

  $$MealRecordsTableProcessedTableManager get mealRecordsRefs {
    final manager = $$MealRecordsTableTableManager(
      $_db,
      $_db.mealRecords,
    ).filter((f) => f.restaurantId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RestaurantsTableFilterComposer
    extends Composer<_$AppDatabase, $RestaurantsTable> {
  $$RestaurantsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averagePrice => $composableBuilder(
    column: $table.averagePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supportedModesJson => $composableBuilder(
    column: $table.supportedModesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourcePoiId => $composableBuilder(
    column: $table.sourcePoiId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sourceUpdatedAt => $composableBuilder(
    column: $table.sourceUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get externalRating => $composableBuilder(
    column: $table.externalRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openingHoursJson => $composableBuilder(
    column: $table.openingHoursJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawJson => $composableBuilder(
    column: $table.rawJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meituanShopId => $composableBuilder(
    column: $table.meituanShopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meituanDeepLink => $composableBuilder(
    column: $table.meituanDeepLink,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meituanWebUrl => $composableBuilder(
    column: $table.meituanWebUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get meituanVerifiedAt => $composableBuilder(
    column: $table.meituanVerifiedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platformStatus => $composableBuilder(
    column: $table.platformStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLowPriority => $composableBuilder(
    column: $table.isLowPriority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> foodItemsRefs(
    Expression<bool> Function($$FoodItemsTableFilterComposer f) f,
  ) {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodItems,
      getReferencedColumn: (t) => t.restaurantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodItemsTableFilterComposer(
            $db: $db,
            $table: $db.foodItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealRecordsRefs(
    Expression<bool> Function($$MealRecordsTableFilterComposer f) f,
  ) {
    final $$MealRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.restaurantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableFilterComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RestaurantsTableOrderingComposer
    extends Composer<_$AppDatabase, $RestaurantsTable> {
  $$RestaurantsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averagePrice => $composableBuilder(
    column: $table.averagePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supportedModesJson => $composableBuilder(
    column: $table.supportedModesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourcePoiId => $composableBuilder(
    column: $table.sourcePoiId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sourceUpdatedAt => $composableBuilder(
    column: $table.sourceUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get externalRating => $composableBuilder(
    column: $table.externalRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openingHoursJson => $composableBuilder(
    column: $table.openingHoursJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawJson => $composableBuilder(
    column: $table.rawJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meituanShopId => $composableBuilder(
    column: $table.meituanShopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meituanDeepLink => $composableBuilder(
    column: $table.meituanDeepLink,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meituanWebUrl => $composableBuilder(
    column: $table.meituanWebUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get meituanVerifiedAt => $composableBuilder(
    column: $table.meituanVerifiedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platformStatus => $composableBuilder(
    column: $table.platformStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLowPriority => $composableBuilder(
    column: $table.isLowPriority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RestaurantsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RestaurantsTable> {
  $$RestaurantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get averagePrice => $composableBuilder(
    column: $table.averagePrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get supportedModesJson => $composableBuilder(
    column: $table.supportedModesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get sourcePoiId => $composableBuilder(
    column: $table.sourcePoiId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sourceUpdatedAt => $composableBuilder(
    column: $table.sourceUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get externalRating => $composableBuilder(
    column: $table.externalRating,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openingHoursJson => $composableBuilder(
    column: $table.openingHoursJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get rawJson =>
      $composableBuilder(column: $table.rawJson, builder: (column) => column);

  GeneratedColumn<String> get meituanShopId => $composableBuilder(
    column: $table.meituanShopId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get meituanDeepLink => $composableBuilder(
    column: $table.meituanDeepLink,
    builder: (column) => column,
  );

  GeneratedColumn<String> get meituanWebUrl => $composableBuilder(
    column: $table.meituanWebUrl,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get meituanVerifiedAt => $composableBuilder(
    column: $table.meituanVerifiedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get platformStatus => $composableBuilder(
    column: $table.platformStatus,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBlocked =>
      $composableBuilder(column: $table.isBlocked, builder: (column) => column);

  GeneratedColumn<bool> get isLowPriority => $composableBuilder(
    column: $table.isLowPriority,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> foodItemsRefs<T extends Object>(
    Expression<T> Function($$FoodItemsTableAnnotationComposer a) f,
  ) {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodItems,
      getReferencedColumn: (t) => t.restaurantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.foodItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mealRecordsRefs<T extends Object>(
    Expression<T> Function($$MealRecordsTableAnnotationComposer a) f,
  ) {
    final $$MealRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.restaurantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RestaurantsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RestaurantsTable,
          RestaurantRow,
          $$RestaurantsTableFilterComposer,
          $$RestaurantsTableOrderingComposer,
          $$RestaurantsTableAnnotationComposer,
          $$RestaurantsTableCreateCompanionBuilder,
          $$RestaurantsTableUpdateCompanionBuilder,
          (RestaurantRow, $$RestaurantsTableReferences),
          RestaurantRow,
          PrefetchHooks Function({bool foodItemsRefs, bool mealRecordsRefs})
        > {
  $$RestaurantsTableTableManager(_$AppDatabase db, $RestaurantsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RestaurantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RestaurantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RestaurantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int?> averagePrice = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> supportedModesJson = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String?> sourcePoiId = const Value.absent(),
                Value<DateTime?> sourceUpdatedAt = const Value.absent(),
                Value<double?> externalRating = const Value.absent(),
                Value<String?> openingHoursJson = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> rawJson = const Value.absent(),
                Value<String?> meituanShopId = const Value.absent(),
                Value<String?> meituanDeepLink = const Value.absent(),
                Value<String?> meituanWebUrl = const Value.absent(),
                Value<DateTime?> meituanVerifiedAt = const Value.absent(),
                Value<String> platformStatus = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isLowPriority = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RestaurantsCompanion(
                id: id,
                ownerId: ownerId,
                name: name,
                category: category,
                averagePrice: averagePrice,
                address: address,
                latitude: latitude,
                longitude: longitude,
                tagsJson: tagsJson,
                supportedModesJson: supportedModesJson,
                source: source,
                sourcePoiId: sourcePoiId,
                sourceUpdatedAt: sourceUpdatedAt,
                externalRating: externalRating,
                openingHoursJson: openingHoursJson,
                phone: phone,
                imageUrl: imageUrl,
                rawJson: rawJson,
                meituanShopId: meituanShopId,
                meituanDeepLink: meituanDeepLink,
                meituanWebUrl: meituanWebUrl,
                meituanVerifiedAt: meituanVerifiedAt,
                platformStatus: platformStatus,
                isBlocked: isBlocked,
                isLowPriority: isLowPriority,
                remoteId: remoteId,
                syncedAt: syncedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> ownerId = const Value.absent(),
                required String name,
                required String category,
                Value<int?> averagePrice = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> supportedModesJson = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String?> sourcePoiId = const Value.absent(),
                Value<DateTime?> sourceUpdatedAt = const Value.absent(),
                Value<double?> externalRating = const Value.absent(),
                Value<String?> openingHoursJson = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> rawJson = const Value.absent(),
                Value<String?> meituanShopId = const Value.absent(),
                Value<String?> meituanDeepLink = const Value.absent(),
                Value<String?> meituanWebUrl = const Value.absent(),
                Value<DateTime?> meituanVerifiedAt = const Value.absent(),
                Value<String> platformStatus = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isLowPriority = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => RestaurantsCompanion.insert(
                id: id,
                ownerId: ownerId,
                name: name,
                category: category,
                averagePrice: averagePrice,
                address: address,
                latitude: latitude,
                longitude: longitude,
                tagsJson: tagsJson,
                supportedModesJson: supportedModesJson,
                source: source,
                sourcePoiId: sourcePoiId,
                sourceUpdatedAt: sourceUpdatedAt,
                externalRating: externalRating,
                openingHoursJson: openingHoursJson,
                phone: phone,
                imageUrl: imageUrl,
                rawJson: rawJson,
                meituanShopId: meituanShopId,
                meituanDeepLink: meituanDeepLink,
                meituanWebUrl: meituanWebUrl,
                meituanVerifiedAt: meituanVerifiedAt,
                platformStatus: platformStatus,
                isBlocked: isBlocked,
                isLowPriority: isLowPriority,
                remoteId: remoteId,
                syncedAt: syncedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RestaurantsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({foodItemsRefs = false, mealRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (foodItemsRefs) db.foodItems,
                    if (mealRecordsRefs) db.mealRecords,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (foodItemsRefs)
                        await $_getPrefetchedData<
                          RestaurantRow,
                          $RestaurantsTable,
                          FoodItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$RestaurantsTableReferences
                              ._foodItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RestaurantsTableReferences(
                                db,
                                table,
                                p0,
                              ).foodItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.restaurantId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (mealRecordsRefs)
                        await $_getPrefetchedData<
                          RestaurantRow,
                          $RestaurantsTable,
                          MealRecordRow
                        >(
                          currentTable: table,
                          referencedTable: $$RestaurantsTableReferences
                              ._mealRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RestaurantsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.restaurantId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RestaurantsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RestaurantsTable,
      RestaurantRow,
      $$RestaurantsTableFilterComposer,
      $$RestaurantsTableOrderingComposer,
      $$RestaurantsTableAnnotationComposer,
      $$RestaurantsTableCreateCompanionBuilder,
      $$RestaurantsTableUpdateCompanionBuilder,
      (RestaurantRow, $$RestaurantsTableReferences),
      RestaurantRow,
      PrefetchHooks Function({bool foodItemsRefs, bool mealRecordsRefs})
    >;
typedef $$FoodItemsTableCreateCompanionBuilder =
    FoodItemsCompanion Function({
      required String id,
      Value<String?> ownerId,
      Value<String?> restaurantId,
      required String name,
      required int price,
      Value<String> tagsJson,
      Value<String> restrictionTagsJson,
      Value<double> averageRating,
      Value<bool> isBlocked,
      Value<bool> isLowPriority,
      Value<String?> imageUrl,
      Value<String?> remoteId,
      Value<DateTime?> syncedAt,
      Value<DateTime?> deletedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$FoodItemsTableUpdateCompanionBuilder =
    FoodItemsCompanion Function({
      Value<String> id,
      Value<String?> ownerId,
      Value<String?> restaurantId,
      Value<String> name,
      Value<int> price,
      Value<String> tagsJson,
      Value<String> restrictionTagsJson,
      Value<double> averageRating,
      Value<bool> isBlocked,
      Value<bool> isLowPriority,
      Value<String?> imageUrl,
      Value<String?> remoteId,
      Value<DateTime?> syncedAt,
      Value<DateTime?> deletedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$FoodItemsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodItemsTable, FoodItemRow> {
  $$FoodItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RestaurantsTable _restaurantIdTable(_$AppDatabase db) =>
      db.restaurants.createAlias(
        $_aliasNameGenerator(db.foodItems.restaurantId, db.restaurants.id),
      );

  $$RestaurantsTableProcessedTableManager? get restaurantId {
    final $_column = $_itemColumn<String>('restaurant_id');
    if ($_column == null) return null;
    final manager = $$RestaurantsTableTableManager(
      $_db,
      $_db.restaurants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_restaurantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MealRecordsTable, List<MealRecordRow>>
  _mealRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealRecords,
    aliasName: $_aliasNameGenerator(db.foodItems.id, db.mealRecords.foodItemId),
  );

  $$MealRecordsTableProcessedTableManager get mealRecordsRefs {
    final manager = $$MealRecordsTableTableManager(
      $_db,
      $_db.mealRecords,
    ).filter((f) => f.foodItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoodItemsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restrictionTagsJson => $composableBuilder(
    column: $table.restrictionTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averageRating => $composableBuilder(
    column: $table.averageRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLowPriority => $composableBuilder(
    column: $table.isLowPriority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RestaurantsTableFilterComposer get restaurantId {
    final $$RestaurantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.restaurantId,
      referencedTable: $db.restaurants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RestaurantsTableFilterComposer(
            $db: $db,
            $table: $db.restaurants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mealRecordsRefs(
    Expression<bool> Function($$MealRecordsTableFilterComposer f) f,
  ) {
    final $$MealRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.foodItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableFilterComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restrictionTagsJson => $composableBuilder(
    column: $table.restrictionTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averageRating => $composableBuilder(
    column: $table.averageRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLowPriority => $composableBuilder(
    column: $table.isLowPriority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$RestaurantsTableOrderingComposer get restaurantId {
    final $$RestaurantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.restaurantId,
      referencedTable: $db.restaurants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RestaurantsTableOrderingComposer(
            $db: $db,
            $table: $db.restaurants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get restrictionTagsJson => $composableBuilder(
    column: $table.restrictionTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get averageRating => $composableBuilder(
    column: $table.averageRating,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBlocked =>
      $composableBuilder(column: $table.isBlocked, builder: (column) => column);

  GeneratedColumn<bool> get isLowPriority => $composableBuilder(
    column: $table.isLowPriority,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RestaurantsTableAnnotationComposer get restaurantId {
    final $$RestaurantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.restaurantId,
      referencedTable: $db.restaurants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RestaurantsTableAnnotationComposer(
            $db: $db,
            $table: $db.restaurants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> mealRecordsRefs<T extends Object>(
    Expression<T> Function($$MealRecordsTableAnnotationComposer a) f,
  ) {
    final $$MealRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.foodItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodItemsTable,
          FoodItemRow,
          $$FoodItemsTableFilterComposer,
          $$FoodItemsTableOrderingComposer,
          $$FoodItemsTableAnnotationComposer,
          $$FoodItemsTableCreateCompanionBuilder,
          $$FoodItemsTableUpdateCompanionBuilder,
          (FoodItemRow, $$FoodItemsTableReferences),
          FoodItemRow,
          PrefetchHooks Function({bool restaurantId, bool mealRecordsRefs})
        > {
  $$FoodItemsTableTableManager(_$AppDatabase db, $FoodItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<String?> restaurantId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> restrictionTagsJson = const Value.absent(),
                Value<double> averageRating = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isLowPriority = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodItemsCompanion(
                id: id,
                ownerId: ownerId,
                restaurantId: restaurantId,
                name: name,
                price: price,
                tagsJson: tagsJson,
                restrictionTagsJson: restrictionTagsJson,
                averageRating: averageRating,
                isBlocked: isBlocked,
                isLowPriority: isLowPriority,
                imageUrl: imageUrl,
                remoteId: remoteId,
                syncedAt: syncedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> ownerId = const Value.absent(),
                Value<String?> restaurantId = const Value.absent(),
                required String name,
                required int price,
                Value<String> tagsJson = const Value.absent(),
                Value<String> restrictionTagsJson = const Value.absent(),
                Value<double> averageRating = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isLowPriority = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FoodItemsCompanion.insert(
                id: id,
                ownerId: ownerId,
                restaurantId: restaurantId,
                name: name,
                price: price,
                tagsJson: tagsJson,
                restrictionTagsJson: restrictionTagsJson,
                averageRating: averageRating,
                isBlocked: isBlocked,
                isLowPriority: isLowPriority,
                imageUrl: imageUrl,
                remoteId: remoteId,
                syncedAt: syncedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FoodItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({restaurantId = false, mealRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealRecordsRefs) db.mealRecords,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (restaurantId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.restaurantId,
                                    referencedTable: $$FoodItemsTableReferences
                                        ._restaurantIdTable(db),
                                    referencedColumn: $$FoodItemsTableReferences
                                        ._restaurantIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mealRecordsRefs)
                        await $_getPrefetchedData<
                          FoodItemRow,
                          $FoodItemsTable,
                          MealRecordRow
                        >(
                          currentTable: table,
                          referencedTable: $$FoodItemsTableReferences
                              ._mealRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FoodItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.foodItemId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FoodItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodItemsTable,
      FoodItemRow,
      $$FoodItemsTableFilterComposer,
      $$FoodItemsTableOrderingComposer,
      $$FoodItemsTableAnnotationComposer,
      $$FoodItemsTableCreateCompanionBuilder,
      $$FoodItemsTableUpdateCompanionBuilder,
      (FoodItemRow, $$FoodItemsTableReferences),
      FoodItemRow,
      PrefetchHooks Function({bool restaurantId, bool mealRecordsRefs})
    >;
typedef $$MealRecordsTableCreateCompanionBuilder =
    MealRecordsCompanion Function({
      required String id,
      Value<String?> ownerId,
      Value<String?> restaurantId,
      Value<String?> foodItemId,
      required String title,
      required DateTime mealTime,
      required String mealType,
      Value<int?> actualCost,
      Value<double?> rating,
      Value<String?> mood,
      Value<String?> weather,
      Value<String?> note,
      Value<bool> regret,
      Value<bool> willingAgain,
      Value<String?> priceFeeling,
      Value<String?> tasteFeeling,
      Value<String?> remoteId,
      Value<DateTime?> syncedAt,
      Value<DateTime?> deletedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$MealRecordsTableUpdateCompanionBuilder =
    MealRecordsCompanion Function({
      Value<String> id,
      Value<String?> ownerId,
      Value<String?> restaurantId,
      Value<String?> foodItemId,
      Value<String> title,
      Value<DateTime> mealTime,
      Value<String> mealType,
      Value<int?> actualCost,
      Value<double?> rating,
      Value<String?> mood,
      Value<String?> weather,
      Value<String?> note,
      Value<bool> regret,
      Value<bool> willingAgain,
      Value<String?> priceFeeling,
      Value<String?> tasteFeeling,
      Value<String?> remoteId,
      Value<DateTime?> syncedAt,
      Value<DateTime?> deletedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$MealRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $MealRecordsTable, MealRecordRow> {
  $$MealRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RestaurantsTable _restaurantIdTable(_$AppDatabase db) =>
      db.restaurants.createAlias(
        $_aliasNameGenerator(db.mealRecords.restaurantId, db.restaurants.id),
      );

  $$RestaurantsTableProcessedTableManager? get restaurantId {
    final $_column = $_itemColumn<String>('restaurant_id');
    if ($_column == null) return null;
    final manager = $$RestaurantsTableTableManager(
      $_db,
      $_db.restaurants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_restaurantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FoodItemsTable _foodItemIdTable(_$AppDatabase db) =>
      db.foodItems.createAlias(
        $_aliasNameGenerator(db.mealRecords.foodItemId, db.foodItems.id),
      );

  $$FoodItemsTableProcessedTableManager? get foodItemId {
    final $_column = $_itemColumn<String>('food_item_id');
    if ($_column == null) return null;
    final manager = $$FoodItemsTableTableManager(
      $_db,
      $_db.foodItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PreferenceSignalsTable, List<PreferenceSignalRow>>
  _preferenceSignalsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.preferenceSignals,
        aliasName: $_aliasNameGenerator(
          db.mealRecords.id,
          db.preferenceSignals.mealRecordId,
        ),
      );

  $$PreferenceSignalsTableProcessedTableManager get preferenceSignalsRefs {
    final manager = $$PreferenceSignalsTableTableManager(
      $_db,
      $_db.preferenceSignals,
    ).filter((f) => f.mealRecordId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _preferenceSignalsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get mealTime => $composableBuilder(
    column: $table.mealTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualCost => $composableBuilder(
    column: $table.actualCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weather => $composableBuilder(
    column: $table.weather,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get regret => $composableBuilder(
    column: $table.regret,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get willingAgain => $composableBuilder(
    column: $table.willingAgain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priceFeeling => $composableBuilder(
    column: $table.priceFeeling,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tasteFeeling => $composableBuilder(
    column: $table.tasteFeeling,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RestaurantsTableFilterComposer get restaurantId {
    final $$RestaurantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.restaurantId,
      referencedTable: $db.restaurants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RestaurantsTableFilterComposer(
            $db: $db,
            $table: $db.restaurants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodItemsTableFilterComposer get foodItemId {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodItemId,
      referencedTable: $db.foodItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodItemsTableFilterComposer(
            $db: $db,
            $table: $db.foodItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> preferenceSignalsRefs(
    Expression<bool> Function($$PreferenceSignalsTableFilterComposer f) f,
  ) {
    final $$PreferenceSignalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.preferenceSignals,
      getReferencedColumn: (t) => t.mealRecordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreferenceSignalsTableFilterComposer(
            $db: $db,
            $table: $db.preferenceSignals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get mealTime => $composableBuilder(
    column: $table.mealTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualCost => $composableBuilder(
    column: $table.actualCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weather => $composableBuilder(
    column: $table.weather,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get regret => $composableBuilder(
    column: $table.regret,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get willingAgain => $composableBuilder(
    column: $table.willingAgain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceFeeling => $composableBuilder(
    column: $table.priceFeeling,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tasteFeeling => $composableBuilder(
    column: $table.tasteFeeling,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$RestaurantsTableOrderingComposer get restaurantId {
    final $$RestaurantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.restaurantId,
      referencedTable: $db.restaurants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RestaurantsTableOrderingComposer(
            $db: $db,
            $table: $db.restaurants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodItemsTableOrderingComposer get foodItemId {
    final $$FoodItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodItemId,
      referencedTable: $db.foodItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodItemsTableOrderingComposer(
            $db: $db,
            $table: $db.foodItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get mealTime =>
      $composableBuilder(column: $table.mealTime, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<int> get actualCost => $composableBuilder(
    column: $table.actualCost,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get weather =>
      $composableBuilder(column: $table.weather, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get regret =>
      $composableBuilder(column: $table.regret, builder: (column) => column);

  GeneratedColumn<bool> get willingAgain => $composableBuilder(
    column: $table.willingAgain,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priceFeeling => $composableBuilder(
    column: $table.priceFeeling,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tasteFeeling => $composableBuilder(
    column: $table.tasteFeeling,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RestaurantsTableAnnotationComposer get restaurantId {
    final $$RestaurantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.restaurantId,
      referencedTable: $db.restaurants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RestaurantsTableAnnotationComposer(
            $db: $db,
            $table: $db.restaurants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodItemsTableAnnotationComposer get foodItemId {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodItemId,
      referencedTable: $db.foodItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.foodItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> preferenceSignalsRefs<T extends Object>(
    Expression<T> Function($$PreferenceSignalsTableAnnotationComposer a) f,
  ) {
    final $$PreferenceSignalsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.preferenceSignals,
          getReferencedColumn: (t) => t.mealRecordId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PreferenceSignalsTableAnnotationComposer(
                $db: $db,
                $table: $db.preferenceSignals,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MealRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealRecordsTable,
          MealRecordRow,
          $$MealRecordsTableFilterComposer,
          $$MealRecordsTableOrderingComposer,
          $$MealRecordsTableAnnotationComposer,
          $$MealRecordsTableCreateCompanionBuilder,
          $$MealRecordsTableUpdateCompanionBuilder,
          (MealRecordRow, $$MealRecordsTableReferences),
          MealRecordRow,
          PrefetchHooks Function({
            bool restaurantId,
            bool foodItemId,
            bool preferenceSignalsRefs,
          })
        > {
  $$MealRecordsTableTableManager(_$AppDatabase db, $MealRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<String?> restaurantId = const Value.absent(),
                Value<String?> foodItemId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> mealTime = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<int?> actualCost = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> mood = const Value.absent(),
                Value<String?> weather = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> regret = const Value.absent(),
                Value<bool> willingAgain = const Value.absent(),
                Value<String?> priceFeeling = const Value.absent(),
                Value<String?> tasteFeeling = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealRecordsCompanion(
                id: id,
                ownerId: ownerId,
                restaurantId: restaurantId,
                foodItemId: foodItemId,
                title: title,
                mealTime: mealTime,
                mealType: mealType,
                actualCost: actualCost,
                rating: rating,
                mood: mood,
                weather: weather,
                note: note,
                regret: regret,
                willingAgain: willingAgain,
                priceFeeling: priceFeeling,
                tasteFeeling: tasteFeeling,
                remoteId: remoteId,
                syncedAt: syncedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> ownerId = const Value.absent(),
                Value<String?> restaurantId = const Value.absent(),
                Value<String?> foodItemId = const Value.absent(),
                required String title,
                required DateTime mealTime,
                required String mealType,
                Value<int?> actualCost = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> mood = const Value.absent(),
                Value<String?> weather = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> regret = const Value.absent(),
                Value<bool> willingAgain = const Value.absent(),
                Value<String?> priceFeeling = const Value.absent(),
                Value<String?> tasteFeeling = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MealRecordsCompanion.insert(
                id: id,
                ownerId: ownerId,
                restaurantId: restaurantId,
                foodItemId: foodItemId,
                title: title,
                mealTime: mealTime,
                mealType: mealType,
                actualCost: actualCost,
                rating: rating,
                mood: mood,
                weather: weather,
                note: note,
                regret: regret,
                willingAgain: willingAgain,
                priceFeeling: priceFeeling,
                tasteFeeling: tasteFeeling,
                remoteId: remoteId,
                syncedAt: syncedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MealRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                restaurantId = false,
                foodItemId = false,
                preferenceSignalsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (preferenceSignalsRefs) db.preferenceSignals,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (restaurantId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.restaurantId,
                                    referencedTable:
                                        $$MealRecordsTableReferences
                                            ._restaurantIdTable(db),
                                    referencedColumn:
                                        $$MealRecordsTableReferences
                                            ._restaurantIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (foodItemId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.foodItemId,
                                    referencedTable:
                                        $$MealRecordsTableReferences
                                            ._foodItemIdTable(db),
                                    referencedColumn:
                                        $$MealRecordsTableReferences
                                            ._foodItemIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (preferenceSignalsRefs)
                        await $_getPrefetchedData<
                          MealRecordRow,
                          $MealRecordsTable,
                          PreferenceSignalRow
                        >(
                          currentTable: table,
                          referencedTable: $$MealRecordsTableReferences
                              ._preferenceSignalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).preferenceSignalsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.mealRecordId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MealRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealRecordsTable,
      MealRecordRow,
      $$MealRecordsTableFilterComposer,
      $$MealRecordsTableOrderingComposer,
      $$MealRecordsTableAnnotationComposer,
      $$MealRecordsTableCreateCompanionBuilder,
      $$MealRecordsTableUpdateCompanionBuilder,
      (MealRecordRow, $$MealRecordsTableReferences),
      MealRecordRow,
      PrefetchHooks Function({
        bool restaurantId,
        bool foodItemId,
        bool preferenceSignalsRefs,
      })
    >;
typedef $$UserPreferencesTableCreateCompanionBuilder =
    UserPreferencesCompanion Function({
      required String id,
      Value<int?> defaultBudget,
      Value<double?> defaultDistanceKm,
      Value<String> defaultMealMode,
      Value<String> restrictionsJson,
      Value<String> tagWeightsJson,
      Value<String> customTagsJson,
      Value<bool> aiEnabled,
      Value<bool> cloudSyncEnabled,
      Value<String?> supabaseUrl,
      Value<String?> supabaseAnonKey,
      Value<String> syncScope,
      Value<String> syncConflictStrategy,
      Value<String> cloudConnectionState,
      Value<String?> cloudUserId,
      Value<String?> localDeviceId,
      Value<String?> authEmail,
      Value<String> authIdentityKind,
      Value<DateTime?> lastSyncedAt,
      Value<String?> lastSyncError,
      Value<String?> weatherApiKey,
      Value<double?> lastLatitude,
      Value<double?> lastLongitude,
      Value<String?> lastWeather,
      Value<String?> amapWebServiceKey,
      Value<String> recommendationProfile,
      Value<int?> monthlyBudget,
      Value<String> mapSource,
      Value<String> recentLocationsJson,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserPreferencesTableUpdateCompanionBuilder =
    UserPreferencesCompanion Function({
      Value<String> id,
      Value<int?> defaultBudget,
      Value<double?> defaultDistanceKm,
      Value<String> defaultMealMode,
      Value<String> restrictionsJson,
      Value<String> tagWeightsJson,
      Value<String> customTagsJson,
      Value<bool> aiEnabled,
      Value<bool> cloudSyncEnabled,
      Value<String?> supabaseUrl,
      Value<String?> supabaseAnonKey,
      Value<String> syncScope,
      Value<String> syncConflictStrategy,
      Value<String> cloudConnectionState,
      Value<String?> cloudUserId,
      Value<String?> localDeviceId,
      Value<String?> authEmail,
      Value<String> authIdentityKind,
      Value<DateTime?> lastSyncedAt,
      Value<String?> lastSyncError,
      Value<String?> weatherApiKey,
      Value<double?> lastLatitude,
      Value<double?> lastLongitude,
      Value<String?> lastWeather,
      Value<String?> amapWebServiceKey,
      Value<String> recommendationProfile,
      Value<int?> monthlyBudget,
      Value<String> mapSource,
      Value<String> recentLocationsJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultBudget => $composableBuilder(
    column: $table.defaultBudget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultDistanceKm => $composableBuilder(
    column: $table.defaultDistanceKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultMealMode => $composableBuilder(
    column: $table.defaultMealMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restrictionsJson => $composableBuilder(
    column: $table.restrictionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagWeightsJson => $composableBuilder(
    column: $table.tagWeightsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customTagsJson => $composableBuilder(
    column: $table.customTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aiEnabled => $composableBuilder(
    column: $table.aiEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get cloudSyncEnabled => $composableBuilder(
    column: $table.cloudSyncEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supabaseUrl => $composableBuilder(
    column: $table.supabaseUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supabaseAnonKey => $composableBuilder(
    column: $table.supabaseAnonKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncScope => $composableBuilder(
    column: $table.syncScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncConflictStrategy => $composableBuilder(
    column: $table.syncConflictStrategy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cloudConnectionState => $composableBuilder(
    column: $table.cloudConnectionState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cloudUserId => $composableBuilder(
    column: $table.cloudUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDeviceId => $composableBuilder(
    column: $table.localDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authEmail => $composableBuilder(
    column: $table.authEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authIdentityKind => $composableBuilder(
    column: $table.authIdentityKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastSyncError => $composableBuilder(
    column: $table.lastSyncError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weatherApiKey => $composableBuilder(
    column: $table.weatherApiKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastLatitude => $composableBuilder(
    column: $table.lastLatitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastLongitude => $composableBuilder(
    column: $table.lastLongitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastWeather => $composableBuilder(
    column: $table.lastWeather,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get amapWebServiceKey => $composableBuilder(
    column: $table.amapWebServiceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recommendationProfile => $composableBuilder(
    column: $table.recommendationProfile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyBudget => $composableBuilder(
    column: $table.monthlyBudget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mapSource => $composableBuilder(
    column: $table.mapSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recentLocationsJson => $composableBuilder(
    column: $table.recentLocationsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultBudget => $composableBuilder(
    column: $table.defaultBudget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultDistanceKm => $composableBuilder(
    column: $table.defaultDistanceKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultMealMode => $composableBuilder(
    column: $table.defaultMealMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restrictionsJson => $composableBuilder(
    column: $table.restrictionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagWeightsJson => $composableBuilder(
    column: $table.tagWeightsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customTagsJson => $composableBuilder(
    column: $table.customTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aiEnabled => $composableBuilder(
    column: $table.aiEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cloudSyncEnabled => $composableBuilder(
    column: $table.cloudSyncEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supabaseUrl => $composableBuilder(
    column: $table.supabaseUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supabaseAnonKey => $composableBuilder(
    column: $table.supabaseAnonKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncScope => $composableBuilder(
    column: $table.syncScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncConflictStrategy => $composableBuilder(
    column: $table.syncConflictStrategy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cloudConnectionState => $composableBuilder(
    column: $table.cloudConnectionState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cloudUserId => $composableBuilder(
    column: $table.cloudUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDeviceId => $composableBuilder(
    column: $table.localDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authEmail => $composableBuilder(
    column: $table.authEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authIdentityKind => $composableBuilder(
    column: $table.authIdentityKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
    column: $table.lastSyncError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weatherApiKey => $composableBuilder(
    column: $table.weatherApiKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastLatitude => $composableBuilder(
    column: $table.lastLatitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastLongitude => $composableBuilder(
    column: $table.lastLongitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastWeather => $composableBuilder(
    column: $table.lastWeather,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amapWebServiceKey => $composableBuilder(
    column: $table.amapWebServiceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recommendationProfile => $composableBuilder(
    column: $table.recommendationProfile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyBudget => $composableBuilder(
    column: $table.monthlyBudget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mapSource => $composableBuilder(
    column: $table.mapSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recentLocationsJson => $composableBuilder(
    column: $table.recentLocationsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get defaultBudget => $composableBuilder(
    column: $table.defaultBudget,
    builder: (column) => column,
  );

  GeneratedColumn<double> get defaultDistanceKm => $composableBuilder(
    column: $table.defaultDistanceKm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultMealMode => $composableBuilder(
    column: $table.defaultMealMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get restrictionsJson => $composableBuilder(
    column: $table.restrictionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagWeightsJson => $composableBuilder(
    column: $table.tagWeightsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customTagsJson => $composableBuilder(
    column: $table.customTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get aiEnabled =>
      $composableBuilder(column: $table.aiEnabled, builder: (column) => column);

  GeneratedColumn<bool> get cloudSyncEnabled => $composableBuilder(
    column: $table.cloudSyncEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supabaseUrl => $composableBuilder(
    column: $table.supabaseUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supabaseAnonKey => $composableBuilder(
    column: $table.supabaseAnonKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncScope =>
      $composableBuilder(column: $table.syncScope, builder: (column) => column);

  GeneratedColumn<String> get syncConflictStrategy => $composableBuilder(
    column: $table.syncConflictStrategy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cloudConnectionState => $composableBuilder(
    column: $table.cloudConnectionState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cloudUserId => $composableBuilder(
    column: $table.cloudUserId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localDeviceId => $composableBuilder(
    column: $table.localDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authEmail =>
      $composableBuilder(column: $table.authEmail, builder: (column) => column);

  GeneratedColumn<String> get authIdentityKind => $composableBuilder(
    column: $table.authIdentityKind,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
    column: $table.lastSyncError,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weatherApiKey => $composableBuilder(
    column: $table.weatherApiKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lastLatitude => $composableBuilder(
    column: $table.lastLatitude,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lastLongitude => $composableBuilder(
    column: $table.lastLongitude,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastWeather => $composableBuilder(
    column: $table.lastWeather,
    builder: (column) => column,
  );

  GeneratedColumn<String> get amapWebServiceKey => $composableBuilder(
    column: $table.amapWebServiceKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recommendationProfile => $composableBuilder(
    column: $table.recommendationProfile,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monthlyBudget => $composableBuilder(
    column: $table.monthlyBudget,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mapSource =>
      $composableBuilder(column: $table.mapSource, builder: (column) => column);

  GeneratedColumn<String> get recentLocationsJson => $composableBuilder(
    column: $table.recentLocationsJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserPreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserPreferencesTable,
          UserPreferenceRow,
          $$UserPreferencesTableFilterComposer,
          $$UserPreferencesTableOrderingComposer,
          $$UserPreferencesTableAnnotationComposer,
          $$UserPreferencesTableCreateCompanionBuilder,
          $$UserPreferencesTableUpdateCompanionBuilder,
          (
            UserPreferenceRow,
            BaseReferences<
              _$AppDatabase,
              $UserPreferencesTable,
              UserPreferenceRow
            >,
          ),
          UserPreferenceRow,
          PrefetchHooks Function()
        > {
  $$UserPreferencesTableTableManager(
    _$AppDatabase db,
    $UserPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int?> defaultBudget = const Value.absent(),
                Value<double?> defaultDistanceKm = const Value.absent(),
                Value<String> defaultMealMode = const Value.absent(),
                Value<String> restrictionsJson = const Value.absent(),
                Value<String> tagWeightsJson = const Value.absent(),
                Value<String> customTagsJson = const Value.absent(),
                Value<bool> aiEnabled = const Value.absent(),
                Value<bool> cloudSyncEnabled = const Value.absent(),
                Value<String?> supabaseUrl = const Value.absent(),
                Value<String?> supabaseAnonKey = const Value.absent(),
                Value<String> syncScope = const Value.absent(),
                Value<String> syncConflictStrategy = const Value.absent(),
                Value<String> cloudConnectionState = const Value.absent(),
                Value<String?> cloudUserId = const Value.absent(),
                Value<String?> localDeviceId = const Value.absent(),
                Value<String?> authEmail = const Value.absent(),
                Value<String> authIdentityKind = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<String?> lastSyncError = const Value.absent(),
                Value<String?> weatherApiKey = const Value.absent(),
                Value<double?> lastLatitude = const Value.absent(),
                Value<double?> lastLongitude = const Value.absent(),
                Value<String?> lastWeather = const Value.absent(),
                Value<String?> amapWebServiceKey = const Value.absent(),
                Value<String> recommendationProfile = const Value.absent(),
                Value<int?> monthlyBudget = const Value.absent(),
                Value<String> mapSource = const Value.absent(),
                Value<String> recentLocationsJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserPreferencesCompanion(
                id: id,
                defaultBudget: defaultBudget,
                defaultDistanceKm: defaultDistanceKm,
                defaultMealMode: defaultMealMode,
                restrictionsJson: restrictionsJson,
                tagWeightsJson: tagWeightsJson,
                customTagsJson: customTagsJson,
                aiEnabled: aiEnabled,
                cloudSyncEnabled: cloudSyncEnabled,
                supabaseUrl: supabaseUrl,
                supabaseAnonKey: supabaseAnonKey,
                syncScope: syncScope,
                syncConflictStrategy: syncConflictStrategy,
                cloudConnectionState: cloudConnectionState,
                cloudUserId: cloudUserId,
                localDeviceId: localDeviceId,
                authEmail: authEmail,
                authIdentityKind: authIdentityKind,
                lastSyncedAt: lastSyncedAt,
                lastSyncError: lastSyncError,
                weatherApiKey: weatherApiKey,
                lastLatitude: lastLatitude,
                lastLongitude: lastLongitude,
                lastWeather: lastWeather,
                amapWebServiceKey: amapWebServiceKey,
                recommendationProfile: recommendationProfile,
                monthlyBudget: monthlyBudget,
                mapSource: mapSource,
                recentLocationsJson: recentLocationsJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int?> defaultBudget = const Value.absent(),
                Value<double?> defaultDistanceKm = const Value.absent(),
                Value<String> defaultMealMode = const Value.absent(),
                Value<String> restrictionsJson = const Value.absent(),
                Value<String> tagWeightsJson = const Value.absent(),
                Value<String> customTagsJson = const Value.absent(),
                Value<bool> aiEnabled = const Value.absent(),
                Value<bool> cloudSyncEnabled = const Value.absent(),
                Value<String?> supabaseUrl = const Value.absent(),
                Value<String?> supabaseAnonKey = const Value.absent(),
                Value<String> syncScope = const Value.absent(),
                Value<String> syncConflictStrategy = const Value.absent(),
                Value<String> cloudConnectionState = const Value.absent(),
                Value<String?> cloudUserId = const Value.absent(),
                Value<String?> localDeviceId = const Value.absent(),
                Value<String?> authEmail = const Value.absent(),
                Value<String> authIdentityKind = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<String?> lastSyncError = const Value.absent(),
                Value<String?> weatherApiKey = const Value.absent(),
                Value<double?> lastLatitude = const Value.absent(),
                Value<double?> lastLongitude = const Value.absent(),
                Value<String?> lastWeather = const Value.absent(),
                Value<String?> amapWebServiceKey = const Value.absent(),
                Value<String> recommendationProfile = const Value.absent(),
                Value<int?> monthlyBudget = const Value.absent(),
                Value<String> mapSource = const Value.absent(),
                Value<String> recentLocationsJson = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserPreferencesCompanion.insert(
                id: id,
                defaultBudget: defaultBudget,
                defaultDistanceKm: defaultDistanceKm,
                defaultMealMode: defaultMealMode,
                restrictionsJson: restrictionsJson,
                tagWeightsJson: tagWeightsJson,
                customTagsJson: customTagsJson,
                aiEnabled: aiEnabled,
                cloudSyncEnabled: cloudSyncEnabled,
                supabaseUrl: supabaseUrl,
                supabaseAnonKey: supabaseAnonKey,
                syncScope: syncScope,
                syncConflictStrategy: syncConflictStrategy,
                cloudConnectionState: cloudConnectionState,
                cloudUserId: cloudUserId,
                localDeviceId: localDeviceId,
                authEmail: authEmail,
                authIdentityKind: authIdentityKind,
                lastSyncedAt: lastSyncedAt,
                lastSyncError: lastSyncError,
                weatherApiKey: weatherApiKey,
                lastLatitude: lastLatitude,
                lastLongitude: lastLongitude,
                lastWeather: lastWeather,
                amapWebServiceKey: amapWebServiceKey,
                recommendationProfile: recommendationProfile,
                monthlyBudget: monthlyBudget,
                mapSource: mapSource,
                recentLocationsJson: recentLocationsJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserPreferencesTable,
      UserPreferenceRow,
      $$UserPreferencesTableFilterComposer,
      $$UserPreferencesTableOrderingComposer,
      $$UserPreferencesTableAnnotationComposer,
      $$UserPreferencesTableCreateCompanionBuilder,
      $$UserPreferencesTableUpdateCompanionBuilder,
      (
        UserPreferenceRow,
        BaseReferences<_$AppDatabase, $UserPreferencesTable, UserPreferenceRow>,
      ),
      UserPreferenceRow,
      PrefetchHooks Function()
    >;
typedef $$VoteRoomsTableCreateCompanionBuilder =
    VoteRoomsCompanion Function({
      required String id,
      required String title,
      Value<String> status,
      Value<String?> roomCode,
      Value<String?> remoteId,
      Value<String?> shareLink,
      Value<bool> isSynced,
      Value<int?> budget,
      Value<double?> maxDistanceKm,
      Value<int?> candidateCount,
      Value<bool> allowNewCandidates,
      Value<DateTime?> endedAt,
      Value<bool> isCreator,
      required DateTime createdAt,
      Value<DateTime?> expiresAt,
      Value<int> rowid,
    });
typedef $$VoteRoomsTableUpdateCompanionBuilder =
    VoteRoomsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> status,
      Value<String?> roomCode,
      Value<String?> remoteId,
      Value<String?> shareLink,
      Value<bool> isSynced,
      Value<int?> budget,
      Value<double?> maxDistanceKm,
      Value<int?> candidateCount,
      Value<bool> allowNewCandidates,
      Value<DateTime?> endedAt,
      Value<bool> isCreator,
      Value<DateTime> createdAt,
      Value<DateTime?> expiresAt,
      Value<int> rowid,
    });

final class $$VoteRoomsTableReferences
    extends BaseReferences<_$AppDatabase, $VoteRoomsTable, VoteRoomRow> {
  $$VoteRoomsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VoteOptionsTable, List<VoteOptionRow>>
  _voteOptionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.voteOptions,
    aliasName: $_aliasNameGenerator(db.voteRooms.id, db.voteOptions.roomId),
  );

  $$VoteOptionsTableProcessedTableManager get voteOptionsRefs {
    final manager = $$VoteOptionsTableTableManager(
      $_db,
      $_db.voteOptions,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_voteOptionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VoteRecordsTable, List<VoteRecordRow>>
  _voteRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.voteRecords,
    aliasName: $_aliasNameGenerator(db.voteRooms.id, db.voteRecords.roomId),
  );

  $$VoteRecordsTableProcessedTableManager get voteRecordsRefs {
    final manager = $$VoteRecordsTableTableManager(
      $_db,
      $_db.voteRecords,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_voteRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VoteRoomsTableFilterComposer
    extends Composer<_$AppDatabase, $VoteRoomsTable> {
  $$VoteRoomsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomCode => $composableBuilder(
    column: $table.roomCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shareLink => $composableBuilder(
    column: $table.shareLink,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get budget => $composableBuilder(
    column: $table.budget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxDistanceKm => $composableBuilder(
    column: $table.maxDistanceKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get candidateCount => $composableBuilder(
    column: $table.candidateCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowNewCandidates => $composableBuilder(
    column: $table.allowNewCandidates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCreator => $composableBuilder(
    column: $table.isCreator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> voteOptionsRefs(
    Expression<bool> Function($$VoteOptionsTableFilterComposer f) f,
  ) {
    final $$VoteOptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voteOptions,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteOptionsTableFilterComposer(
            $db: $db,
            $table: $db.voteOptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> voteRecordsRefs(
    Expression<bool> Function($$VoteRecordsTableFilterComposer f) f,
  ) {
    final $$VoteRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voteRecords,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRecordsTableFilterComposer(
            $db: $db,
            $table: $db.voteRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VoteRoomsTableOrderingComposer
    extends Composer<_$AppDatabase, $VoteRoomsTable> {
  $$VoteRoomsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomCode => $composableBuilder(
    column: $table.roomCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shareLink => $composableBuilder(
    column: $table.shareLink,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get budget => $composableBuilder(
    column: $table.budget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxDistanceKm => $composableBuilder(
    column: $table.maxDistanceKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get candidateCount => $composableBuilder(
    column: $table.candidateCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowNewCandidates => $composableBuilder(
    column: $table.allowNewCandidates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCreator => $composableBuilder(
    column: $table.isCreator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VoteRoomsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoteRoomsTable> {
  $$VoteRoomsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get roomCode =>
      $composableBuilder(column: $table.roomCode, builder: (column) => column);

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<String> get shareLink =>
      $composableBuilder(column: $table.shareLink, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<int> get budget =>
      $composableBuilder(column: $table.budget, builder: (column) => column);

  GeneratedColumn<double> get maxDistanceKm => $composableBuilder(
    column: $table.maxDistanceKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get candidateCount => $composableBuilder(
    column: $table.candidateCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowNewCandidates => $composableBuilder(
    column: $table.allowNewCandidates,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<bool> get isCreator =>
      $composableBuilder(column: $table.isCreator, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  Expression<T> voteOptionsRefs<T extends Object>(
    Expression<T> Function($$VoteOptionsTableAnnotationComposer a) f,
  ) {
    final $$VoteOptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voteOptions,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteOptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.voteOptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> voteRecordsRefs<T extends Object>(
    Expression<T> Function($$VoteRecordsTableAnnotationComposer a) f,
  ) {
    final $$VoteRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voteRecords,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.voteRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VoteRoomsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoteRoomsTable,
          VoteRoomRow,
          $$VoteRoomsTableFilterComposer,
          $$VoteRoomsTableOrderingComposer,
          $$VoteRoomsTableAnnotationComposer,
          $$VoteRoomsTableCreateCompanionBuilder,
          $$VoteRoomsTableUpdateCompanionBuilder,
          (VoteRoomRow, $$VoteRoomsTableReferences),
          VoteRoomRow,
          PrefetchHooks Function({bool voteOptionsRefs, bool voteRecordsRefs})
        > {
  $$VoteRoomsTableTableManager(_$AppDatabase db, $VoteRoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoteRoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoteRoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoteRoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> roomCode = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<String?> shareLink = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<int?> budget = const Value.absent(),
                Value<double?> maxDistanceKm = const Value.absent(),
                Value<int?> candidateCount = const Value.absent(),
                Value<bool> allowNewCandidates = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> isCreator = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoteRoomsCompanion(
                id: id,
                title: title,
                status: status,
                roomCode: roomCode,
                remoteId: remoteId,
                shareLink: shareLink,
                isSynced: isSynced,
                budget: budget,
                maxDistanceKm: maxDistanceKm,
                candidateCount: candidateCount,
                allowNewCandidates: allowNewCandidates,
                endedAt: endedAt,
                isCreator: isCreator,
                createdAt: createdAt,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String> status = const Value.absent(),
                Value<String?> roomCode = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<String?> shareLink = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<int?> budget = const Value.absent(),
                Value<double?> maxDistanceKm = const Value.absent(),
                Value<int?> candidateCount = const Value.absent(),
                Value<bool> allowNewCandidates = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> isCreator = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoteRoomsCompanion.insert(
                id: id,
                title: title,
                status: status,
                roomCode: roomCode,
                remoteId: remoteId,
                shareLink: shareLink,
                isSynced: isSynced,
                budget: budget,
                maxDistanceKm: maxDistanceKm,
                candidateCount: candidateCount,
                allowNewCandidates: allowNewCandidates,
                endedAt: endedAt,
                isCreator: isCreator,
                createdAt: createdAt,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VoteRoomsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({voteOptionsRefs = false, voteRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (voteOptionsRefs) db.voteOptions,
                    if (voteRecordsRefs) db.voteRecords,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (voteOptionsRefs)
                        await $_getPrefetchedData<
                          VoteRoomRow,
                          $VoteRoomsTable,
                          VoteOptionRow
                        >(
                          currentTable: table,
                          referencedTable: $$VoteRoomsTableReferences
                              ._voteOptionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VoteRoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).voteOptionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.roomId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (voteRecordsRefs)
                        await $_getPrefetchedData<
                          VoteRoomRow,
                          $VoteRoomsTable,
                          VoteRecordRow
                        >(
                          currentTable: table,
                          referencedTable: $$VoteRoomsTableReferences
                              ._voteRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VoteRoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).voteRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.roomId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VoteRoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoteRoomsTable,
      VoteRoomRow,
      $$VoteRoomsTableFilterComposer,
      $$VoteRoomsTableOrderingComposer,
      $$VoteRoomsTableAnnotationComposer,
      $$VoteRoomsTableCreateCompanionBuilder,
      $$VoteRoomsTableUpdateCompanionBuilder,
      (VoteRoomRow, $$VoteRoomsTableReferences),
      VoteRoomRow,
      PrefetchHooks Function({bool voteOptionsRefs, bool voteRecordsRefs})
    >;
typedef $$VoteOptionsTableCreateCompanionBuilder =
    VoteOptionsCompanion Function({
      required String id,
      required String roomId,
      required String targetType,
      required String targetId,
      required String title,
      Value<int?> price,
      Value<double?> distanceKm,
      Value<int> rowid,
    });
typedef $$VoteOptionsTableUpdateCompanionBuilder =
    VoteOptionsCompanion Function({
      Value<String> id,
      Value<String> roomId,
      Value<String> targetType,
      Value<String> targetId,
      Value<String> title,
      Value<int?> price,
      Value<double?> distanceKm,
      Value<int> rowid,
    });

final class $$VoteOptionsTableReferences
    extends BaseReferences<_$AppDatabase, $VoteOptionsTable, VoteOptionRow> {
  $$VoteOptionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VoteRoomsTable _roomIdTable(_$AppDatabase db) =>
      db.voteRooms.createAlias(
        $_aliasNameGenerator(db.voteOptions.roomId, db.voteRooms.id),
      );

  $$VoteRoomsTableProcessedTableManager get roomId {
    final $_column = $_itemColumn<String>('room_id')!;

    final manager = $$VoteRoomsTableTableManager(
      $_db,
      $_db.voteRooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$VoteRecordsTable, List<VoteRecordRow>>
  _voteRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.voteRecords,
    aliasName: $_aliasNameGenerator(db.voteOptions.id, db.voteRecords.optionId),
  );

  $$VoteRecordsTableProcessedTableManager get voteRecordsRefs {
    final manager = $$VoteRecordsTableTableManager(
      $_db,
      $_db.voteRecords,
    ).filter((f) => f.optionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_voteRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VoteOptionsTableFilterComposer
    extends Composer<_$AppDatabase, $VoteOptionsTable> {
  $$VoteOptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnFilters(column),
  );

  $$VoteRoomsTableFilterComposer get roomId {
    final $$VoteRoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.voteRooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRoomsTableFilterComposer(
            $db: $db,
            $table: $db.voteRooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> voteRecordsRefs(
    Expression<bool> Function($$VoteRecordsTableFilterComposer f) f,
  ) {
    final $$VoteRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voteRecords,
      getReferencedColumn: (t) => t.optionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRecordsTableFilterComposer(
            $db: $db,
            $table: $db.voteRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VoteOptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $VoteOptionsTable> {
  $$VoteOptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnOrderings(column),
  );

  $$VoteRoomsTableOrderingComposer get roomId {
    final $$VoteRoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.voteRooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRoomsTableOrderingComposer(
            $db: $db,
            $table: $db.voteRooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VoteOptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoteOptionsTable> {
  $$VoteOptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => column,
  );

  $$VoteRoomsTableAnnotationComposer get roomId {
    final $$VoteRoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.voteRooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.voteRooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> voteRecordsRefs<T extends Object>(
    Expression<T> Function($$VoteRecordsTableAnnotationComposer a) f,
  ) {
    final $$VoteRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voteRecords,
      getReferencedColumn: (t) => t.optionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.voteRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VoteOptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoteOptionsTable,
          VoteOptionRow,
          $$VoteOptionsTableFilterComposer,
          $$VoteOptionsTableOrderingComposer,
          $$VoteOptionsTableAnnotationComposer,
          $$VoteOptionsTableCreateCompanionBuilder,
          $$VoteOptionsTableUpdateCompanionBuilder,
          (VoteOptionRow, $$VoteOptionsTableReferences),
          VoteOptionRow,
          PrefetchHooks Function({bool roomId, bool voteRecordsRefs})
        > {
  $$VoteOptionsTableTableManager(_$AppDatabase db, $VoteOptionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoteOptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoteOptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoteOptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> roomId = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int?> price = const Value.absent(),
                Value<double?> distanceKm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoteOptionsCompanion(
                id: id,
                roomId: roomId,
                targetType: targetType,
                targetId: targetId,
                title: title,
                price: price,
                distanceKm: distanceKm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String roomId,
                required String targetType,
                required String targetId,
                required String title,
                Value<int?> price = const Value.absent(),
                Value<double?> distanceKm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoteOptionsCompanion.insert(
                id: id,
                roomId: roomId,
                targetType: targetType,
                targetId: targetId,
                title: title,
                price: price,
                distanceKm: distanceKm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VoteOptionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false, voteRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (voteRecordsRefs) db.voteRecords],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.roomId,
                                referencedTable: $$VoteOptionsTableReferences
                                    ._roomIdTable(db),
                                referencedColumn: $$VoteOptionsTableReferences
                                    ._roomIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (voteRecordsRefs)
                    await $_getPrefetchedData<
                      VoteOptionRow,
                      $VoteOptionsTable,
                      VoteRecordRow
                    >(
                      currentTable: table,
                      referencedTable: $$VoteOptionsTableReferences
                          ._voteRecordsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$VoteOptionsTableReferences(
                            db,
                            table,
                            p0,
                          ).voteRecordsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.optionId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$VoteOptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoteOptionsTable,
      VoteOptionRow,
      $$VoteOptionsTableFilterComposer,
      $$VoteOptionsTableOrderingComposer,
      $$VoteOptionsTableAnnotationComposer,
      $$VoteOptionsTableCreateCompanionBuilder,
      $$VoteOptionsTableUpdateCompanionBuilder,
      (VoteOptionRow, $$VoteOptionsTableReferences),
      VoteOptionRow,
      PrefetchHooks Function({bool roomId, bool voteRecordsRefs})
    >;
typedef $$VoteRecordsTableCreateCompanionBuilder =
    VoteRecordsCompanion Function({
      required String id,
      required String roomId,
      required String optionId,
      required String voterName,
      required double score,
      Value<bool> isRejected,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$VoteRecordsTableUpdateCompanionBuilder =
    VoteRecordsCompanion Function({
      Value<String> id,
      Value<String> roomId,
      Value<String> optionId,
      Value<String> voterName,
      Value<double> score,
      Value<bool> isRejected,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$VoteRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $VoteRecordsTable, VoteRecordRow> {
  $$VoteRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VoteRoomsTable _roomIdTable(_$AppDatabase db) =>
      db.voteRooms.createAlias(
        $_aliasNameGenerator(db.voteRecords.roomId, db.voteRooms.id),
      );

  $$VoteRoomsTableProcessedTableManager get roomId {
    final $_column = $_itemColumn<String>('room_id')!;

    final manager = $$VoteRoomsTableTableManager(
      $_db,
      $_db.voteRooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VoteOptionsTable _optionIdTable(_$AppDatabase db) =>
      db.voteOptions.createAlias(
        $_aliasNameGenerator(db.voteRecords.optionId, db.voteOptions.id),
      );

  $$VoteOptionsTableProcessedTableManager get optionId {
    final $_column = $_itemColumn<String>('option_id')!;

    final manager = $$VoteOptionsTableTableManager(
      $_db,
      $_db.voteOptions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_optionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VoteRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $VoteRecordsTable> {
  $$VoteRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voterName => $composableBuilder(
    column: $table.voterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRejected => $composableBuilder(
    column: $table.isRejected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VoteRoomsTableFilterComposer get roomId {
    final $$VoteRoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.voteRooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRoomsTableFilterComposer(
            $db: $db,
            $table: $db.voteRooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VoteOptionsTableFilterComposer get optionId {
    final $$VoteOptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionId,
      referencedTable: $db.voteOptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteOptionsTableFilterComposer(
            $db: $db,
            $table: $db.voteOptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VoteRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $VoteRecordsTable> {
  $$VoteRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voterName => $composableBuilder(
    column: $table.voterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRejected => $composableBuilder(
    column: $table.isRejected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VoteRoomsTableOrderingComposer get roomId {
    final $$VoteRoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.voteRooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRoomsTableOrderingComposer(
            $db: $db,
            $table: $db.voteRooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VoteOptionsTableOrderingComposer get optionId {
    final $$VoteOptionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionId,
      referencedTable: $db.voteOptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteOptionsTableOrderingComposer(
            $db: $db,
            $table: $db.voteOptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VoteRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoteRecordsTable> {
  $$VoteRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get voterName =>
      $composableBuilder(column: $table.voterName, builder: (column) => column);

  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<bool> get isRejected => $composableBuilder(
    column: $table.isRejected,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VoteRoomsTableAnnotationComposer get roomId {
    final $$VoteRoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.voteRooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteRoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.voteRooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VoteOptionsTableAnnotationComposer get optionId {
    final $$VoteOptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionId,
      referencedTable: $db.voteOptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoteOptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.voteOptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VoteRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoteRecordsTable,
          VoteRecordRow,
          $$VoteRecordsTableFilterComposer,
          $$VoteRecordsTableOrderingComposer,
          $$VoteRecordsTableAnnotationComposer,
          $$VoteRecordsTableCreateCompanionBuilder,
          $$VoteRecordsTableUpdateCompanionBuilder,
          (VoteRecordRow, $$VoteRecordsTableReferences),
          VoteRecordRow,
          PrefetchHooks Function({bool roomId, bool optionId})
        > {
  $$VoteRecordsTableTableManager(_$AppDatabase db, $VoteRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoteRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoteRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoteRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> roomId = const Value.absent(),
                Value<String> optionId = const Value.absent(),
                Value<String> voterName = const Value.absent(),
                Value<double> score = const Value.absent(),
                Value<bool> isRejected = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoteRecordsCompanion(
                id: id,
                roomId: roomId,
                optionId: optionId,
                voterName: voterName,
                score: score,
                isRejected: isRejected,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String roomId,
                required String optionId,
                required String voterName,
                required double score,
                Value<bool> isRejected = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => VoteRecordsCompanion.insert(
                id: id,
                roomId: roomId,
                optionId: optionId,
                voterName: voterName,
                score: score,
                isRejected: isRejected,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VoteRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false, optionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.roomId,
                                referencedTable: $$VoteRecordsTableReferences
                                    ._roomIdTable(db),
                                referencedColumn: $$VoteRecordsTableReferences
                                    ._roomIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (optionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.optionId,
                                referencedTable: $$VoteRecordsTableReferences
                                    ._optionIdTable(db),
                                referencedColumn: $$VoteRecordsTableReferences
                                    ._optionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VoteRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoteRecordsTable,
      VoteRecordRow,
      $$VoteRecordsTableFilterComposer,
      $$VoteRecordsTableOrderingComposer,
      $$VoteRecordsTableAnnotationComposer,
      $$VoteRecordsTableCreateCompanionBuilder,
      $$VoteRecordsTableUpdateCompanionBuilder,
      (VoteRecordRow, $$VoteRecordsTableReferences),
      VoteRecordRow,
      PrefetchHooks Function({bool roomId, bool optionId})
    >;
typedef $$RecommendationRejectionsTableCreateCompanionBuilder =
    RecommendationRejectionsCompanion Function({
      required String id,
      required String targetType,
      required String targetId,
      required DateTime rejectedAt,
      required DateTime expiresAt,
      Value<int> rowid,
    });
typedef $$RecommendationRejectionsTableUpdateCompanionBuilder =
    RecommendationRejectionsCompanion Function({
      Value<String> id,
      Value<String> targetType,
      Value<String> targetId,
      Value<DateTime> rejectedAt,
      Value<DateTime> expiresAt,
      Value<int> rowid,
    });

class $$RecommendationRejectionsTableFilterComposer
    extends Composer<_$AppDatabase, $RecommendationRejectionsTable> {
  $$RecommendationRejectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get rejectedAt => $composableBuilder(
    column: $table.rejectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecommendationRejectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecommendationRejectionsTable> {
  $$RecommendationRejectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get rejectedAt => $composableBuilder(
    column: $table.rejectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecommendationRejectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecommendationRejectionsTable> {
  $$RecommendationRejectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<DateTime> get rejectedAt => $composableBuilder(
    column: $table.rejectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $$RecommendationRejectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecommendationRejectionsTable,
          RecommendationRejectionRow,
          $$RecommendationRejectionsTableFilterComposer,
          $$RecommendationRejectionsTableOrderingComposer,
          $$RecommendationRejectionsTableAnnotationComposer,
          $$RecommendationRejectionsTableCreateCompanionBuilder,
          $$RecommendationRejectionsTableUpdateCompanionBuilder,
          (
            RecommendationRejectionRow,
            BaseReferences<
              _$AppDatabase,
              $RecommendationRejectionsTable,
              RecommendationRejectionRow
            >,
          ),
          RecommendationRejectionRow,
          PrefetchHooks Function()
        > {
  $$RecommendationRejectionsTableTableManager(
    _$AppDatabase db,
    $RecommendationRejectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationRejectionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$RecommendationRejectionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RecommendationRejectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<DateTime> rejectedAt = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecommendationRejectionsCompanion(
                id: id,
                targetType: targetType,
                targetId: targetId,
                rejectedAt: rejectedAt,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String targetType,
                required String targetId,
                required DateTime rejectedAt,
                required DateTime expiresAt,
                Value<int> rowid = const Value.absent(),
              }) => RecommendationRejectionsCompanion.insert(
                id: id,
                targetType: targetType,
                targetId: targetId,
                rejectedAt: rejectedAt,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecommendationRejectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecommendationRejectionsTable,
      RecommendationRejectionRow,
      $$RecommendationRejectionsTableFilterComposer,
      $$RecommendationRejectionsTableOrderingComposer,
      $$RecommendationRejectionsTableAnnotationComposer,
      $$RecommendationRejectionsTableCreateCompanionBuilder,
      $$RecommendationRejectionsTableUpdateCompanionBuilder,
      (
        RecommendationRejectionRow,
        BaseReferences<
          _$AppDatabase,
          $RecommendationRejectionsTable,
          RecommendationRejectionRow
        >,
      ),
      RecommendationRejectionRow,
      PrefetchHooks Function()
    >;
typedef $$CloudSyncLogsTableCreateCompanionBuilder =
    CloudSyncLogsCompanion Function({
      required String id,
      required String operation,
      required String status,
      Value<String?> scope,
      Value<String?> objectType,
      Value<String?> objectId,
      Value<String?> errorType,
      required String message,
      Value<String?> conflictStrategy,
      Value<int> retryCount,
      required DateTime startedAt,
      Value<DateTime?> finishedAt,
      Value<int> rowid,
    });
typedef $$CloudSyncLogsTableUpdateCompanionBuilder =
    CloudSyncLogsCompanion Function({
      Value<String> id,
      Value<String> operation,
      Value<String> status,
      Value<String?> scope,
      Value<String?> objectType,
      Value<String?> objectId,
      Value<String?> errorType,
      Value<String> message,
      Value<String?> conflictStrategy,
      Value<int> retryCount,
      Value<DateTime> startedAt,
      Value<DateTime?> finishedAt,
      Value<int> rowid,
    });

class $$CloudSyncLogsTableFilterComposer
    extends Composer<_$AppDatabase, $CloudSyncLogsTable> {
  $$CloudSyncLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get objectType => $composableBuilder(
    column: $table.objectType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get objectId => $composableBuilder(
    column: $table.objectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conflictStrategy => $composableBuilder(
    column: $table.conflictStrategy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CloudSyncLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $CloudSyncLogsTable> {
  $$CloudSyncLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get objectType => $composableBuilder(
    column: $table.objectType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get objectId => $composableBuilder(
    column: $table.objectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conflictStrategy => $composableBuilder(
    column: $table.conflictStrategy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CloudSyncLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CloudSyncLogsTable> {
  $$CloudSyncLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get objectType => $composableBuilder(
    column: $table.objectType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get objectId =>
      $composableBuilder(column: $table.objectId, builder: (column) => column);

  GeneratedColumn<String> get errorType =>
      $composableBuilder(column: $table.errorType, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<String> get conflictStrategy => $composableBuilder(
    column: $table.conflictStrategy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );
}

class $$CloudSyncLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CloudSyncLogsTable,
          CloudSyncLogRow,
          $$CloudSyncLogsTableFilterComposer,
          $$CloudSyncLogsTableOrderingComposer,
          $$CloudSyncLogsTableAnnotationComposer,
          $$CloudSyncLogsTableCreateCompanionBuilder,
          $$CloudSyncLogsTableUpdateCompanionBuilder,
          (
            CloudSyncLogRow,
            BaseReferences<_$AppDatabase, $CloudSyncLogsTable, CloudSyncLogRow>,
          ),
          CloudSyncLogRow,
          PrefetchHooks Function()
        > {
  $$CloudSyncLogsTableTableManager(_$AppDatabase db, $CloudSyncLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CloudSyncLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CloudSyncLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CloudSyncLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> scope = const Value.absent(),
                Value<String?> objectType = const Value.absent(),
                Value<String?> objectId = const Value.absent(),
                Value<String?> errorType = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<String?> conflictStrategy = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CloudSyncLogsCompanion(
                id: id,
                operation: operation,
                status: status,
                scope: scope,
                objectType: objectType,
                objectId: objectId,
                errorType: errorType,
                message: message,
                conflictStrategy: conflictStrategy,
                retryCount: retryCount,
                startedAt: startedAt,
                finishedAt: finishedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operation,
                required String status,
                Value<String?> scope = const Value.absent(),
                Value<String?> objectType = const Value.absent(),
                Value<String?> objectId = const Value.absent(),
                Value<String?> errorType = const Value.absent(),
                required String message,
                Value<String?> conflictStrategy = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                required DateTime startedAt,
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CloudSyncLogsCompanion.insert(
                id: id,
                operation: operation,
                status: status,
                scope: scope,
                objectType: objectType,
                objectId: objectId,
                errorType: errorType,
                message: message,
                conflictStrategy: conflictStrategy,
                retryCount: retryCount,
                startedAt: startedAt,
                finishedAt: finishedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CloudSyncLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CloudSyncLogsTable,
      CloudSyncLogRow,
      $$CloudSyncLogsTableFilterComposer,
      $$CloudSyncLogsTableOrderingComposer,
      $$CloudSyncLogsTableAnnotationComposer,
      $$CloudSyncLogsTableCreateCompanionBuilder,
      $$CloudSyncLogsTableUpdateCompanionBuilder,
      (
        CloudSyncLogRow,
        BaseReferences<_$AppDatabase, $CloudSyncLogsTable, CloudSyncLogRow>,
      ),
      CloudSyncLogRow,
      PrefetchHooks Function()
    >;
typedef $$CloudConflictsTableCreateCompanionBuilder =
    CloudConflictsCompanion Function({
      required String id,
      required String objectType,
      required String objectId,
      Value<String?> fieldName,
      required String localPayloadJson,
      required String remotePayloadJson,
      Value<String> status,
      Value<String?> resolution,
      required DateTime detectedAt,
      Value<DateTime?> resolvedAt,
      Value<int> rowid,
    });
typedef $$CloudConflictsTableUpdateCompanionBuilder =
    CloudConflictsCompanion Function({
      Value<String> id,
      Value<String> objectType,
      Value<String> objectId,
      Value<String?> fieldName,
      Value<String> localPayloadJson,
      Value<String> remotePayloadJson,
      Value<String> status,
      Value<String?> resolution,
      Value<DateTime> detectedAt,
      Value<DateTime?> resolvedAt,
      Value<int> rowid,
    });

class $$CloudConflictsTableFilterComposer
    extends Composer<_$AppDatabase, $CloudConflictsTable> {
  $$CloudConflictsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get objectType => $composableBuilder(
    column: $table.objectType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get objectId => $composableBuilder(
    column: $table.objectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPayloadJson => $composableBuilder(
    column: $table.localPayloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remotePayloadJson => $composableBuilder(
    column: $table.remotePayloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolution => $composableBuilder(
    column: $table.resolution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get detectedAt => $composableBuilder(
    column: $table.detectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CloudConflictsTableOrderingComposer
    extends Composer<_$AppDatabase, $CloudConflictsTable> {
  $$CloudConflictsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get objectType => $composableBuilder(
    column: $table.objectType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get objectId => $composableBuilder(
    column: $table.objectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPayloadJson => $composableBuilder(
    column: $table.localPayloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remotePayloadJson => $composableBuilder(
    column: $table.remotePayloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolution => $composableBuilder(
    column: $table.resolution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get detectedAt => $composableBuilder(
    column: $table.detectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CloudConflictsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CloudConflictsTable> {
  $$CloudConflictsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get objectType => $composableBuilder(
    column: $table.objectType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get objectId =>
      $composableBuilder(column: $table.objectId, builder: (column) => column);

  GeneratedColumn<String> get fieldName =>
      $composableBuilder(column: $table.fieldName, builder: (column) => column);

  GeneratedColumn<String> get localPayloadJson => $composableBuilder(
    column: $table.localPayloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remotePayloadJson => $composableBuilder(
    column: $table.remotePayloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get resolution => $composableBuilder(
    column: $table.resolution,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get detectedAt => $composableBuilder(
    column: $table.detectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );
}

class $$CloudConflictsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CloudConflictsTable,
          CloudConflictRow,
          $$CloudConflictsTableFilterComposer,
          $$CloudConflictsTableOrderingComposer,
          $$CloudConflictsTableAnnotationComposer,
          $$CloudConflictsTableCreateCompanionBuilder,
          $$CloudConflictsTableUpdateCompanionBuilder,
          (
            CloudConflictRow,
            BaseReferences<
              _$AppDatabase,
              $CloudConflictsTable,
              CloudConflictRow
            >,
          ),
          CloudConflictRow,
          PrefetchHooks Function()
        > {
  $$CloudConflictsTableTableManager(
    _$AppDatabase db,
    $CloudConflictsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CloudConflictsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CloudConflictsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CloudConflictsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> objectType = const Value.absent(),
                Value<String> objectId = const Value.absent(),
                Value<String?> fieldName = const Value.absent(),
                Value<String> localPayloadJson = const Value.absent(),
                Value<String> remotePayloadJson = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> resolution = const Value.absent(),
                Value<DateTime> detectedAt = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CloudConflictsCompanion(
                id: id,
                objectType: objectType,
                objectId: objectId,
                fieldName: fieldName,
                localPayloadJson: localPayloadJson,
                remotePayloadJson: remotePayloadJson,
                status: status,
                resolution: resolution,
                detectedAt: detectedAt,
                resolvedAt: resolvedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String objectType,
                required String objectId,
                Value<String?> fieldName = const Value.absent(),
                required String localPayloadJson,
                required String remotePayloadJson,
                Value<String> status = const Value.absent(),
                Value<String?> resolution = const Value.absent(),
                required DateTime detectedAt,
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CloudConflictsCompanion.insert(
                id: id,
                objectType: objectType,
                objectId: objectId,
                fieldName: fieldName,
                localPayloadJson: localPayloadJson,
                remotePayloadJson: remotePayloadJson,
                status: status,
                resolution: resolution,
                detectedAt: detectedAt,
                resolvedAt: resolvedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CloudConflictsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CloudConflictsTable,
      CloudConflictRow,
      $$CloudConflictsTableFilterComposer,
      $$CloudConflictsTableOrderingComposer,
      $$CloudConflictsTableAnnotationComposer,
      $$CloudConflictsTableCreateCompanionBuilder,
      $$CloudConflictsTableUpdateCompanionBuilder,
      (
        CloudConflictRow,
        BaseReferences<_$AppDatabase, $CloudConflictsTable, CloudConflictRow>,
      ),
      CloudConflictRow,
      PrefetchHooks Function()
    >;
typedef $$PreferenceSignalsTableCreateCompanionBuilder =
    PreferenceSignalsCompanion Function({
      required String id,
      required String targetType,
      Value<String?> targetId,
      Value<String?> tag,
      required double delta,
      required String reason,
      Value<String?> mealRecordId,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$PreferenceSignalsTableUpdateCompanionBuilder =
    PreferenceSignalsCompanion Function({
      Value<String> id,
      Value<String> targetType,
      Value<String?> targetId,
      Value<String?> tag,
      Value<double> delta,
      Value<String> reason,
      Value<String?> mealRecordId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$PreferenceSignalsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PreferenceSignalsTable,
          PreferenceSignalRow
        > {
  $$PreferenceSignalsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MealRecordsTable _mealRecordIdTable(_$AppDatabase db) =>
      db.mealRecords.createAlias(
        $_aliasNameGenerator(
          db.preferenceSignals.mealRecordId,
          db.mealRecords.id,
        ),
      );

  $$MealRecordsTableProcessedTableManager? get mealRecordId {
    final $_column = $_itemColumn<String>('meal_record_id');
    if ($_column == null) return null;
    final manager = $$MealRecordsTableTableManager(
      $_db,
      $_db.mealRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealRecordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PreferenceSignalsTableFilterComposer
    extends Composer<_$AppDatabase, $PreferenceSignalsTable> {
  $$PreferenceSignalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get delta => $composableBuilder(
    column: $table.delta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MealRecordsTableFilterComposer get mealRecordId {
    final $$MealRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealRecordId,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableFilterComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PreferenceSignalsTableOrderingComposer
    extends Composer<_$AppDatabase, $PreferenceSignalsTable> {
  $$PreferenceSignalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get delta => $composableBuilder(
    column: $table.delta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealRecordsTableOrderingComposer get mealRecordId {
    final $$MealRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealRecordId,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PreferenceSignalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PreferenceSignalsTable> {
  $$PreferenceSignalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<double> get delta =>
      $composableBuilder(column: $table.delta, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$MealRecordsTableAnnotationComposer get mealRecordId {
    final $$MealRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealRecordId,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PreferenceSignalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PreferenceSignalsTable,
          PreferenceSignalRow,
          $$PreferenceSignalsTableFilterComposer,
          $$PreferenceSignalsTableOrderingComposer,
          $$PreferenceSignalsTableAnnotationComposer,
          $$PreferenceSignalsTableCreateCompanionBuilder,
          $$PreferenceSignalsTableUpdateCompanionBuilder,
          (PreferenceSignalRow, $$PreferenceSignalsTableReferences),
          PreferenceSignalRow,
          PrefetchHooks Function({bool mealRecordId})
        > {
  $$PreferenceSignalsTableTableManager(
    _$AppDatabase db,
    $PreferenceSignalsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PreferenceSignalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PreferenceSignalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PreferenceSignalsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<String?> targetId = const Value.absent(),
                Value<String?> tag = const Value.absent(),
                Value<double> delta = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String?> mealRecordId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PreferenceSignalsCompanion(
                id: id,
                targetType: targetType,
                targetId: targetId,
                tag: tag,
                delta: delta,
                reason: reason,
                mealRecordId: mealRecordId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String targetType,
                Value<String?> targetId = const Value.absent(),
                Value<String?> tag = const Value.absent(),
                required double delta,
                required String reason,
                Value<String?> mealRecordId = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PreferenceSignalsCompanion.insert(
                id: id,
                targetType: targetType,
                targetId: targetId,
                tag: tag,
                delta: delta,
                reason: reason,
                mealRecordId: mealRecordId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PreferenceSignalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealRecordId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (mealRecordId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.mealRecordId,
                                referencedTable:
                                    $$PreferenceSignalsTableReferences
                                        ._mealRecordIdTable(db),
                                referencedColumn:
                                    $$PreferenceSignalsTableReferences
                                        ._mealRecordIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PreferenceSignalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PreferenceSignalsTable,
      PreferenceSignalRow,
      $$PreferenceSignalsTableFilterComposer,
      $$PreferenceSignalsTableOrderingComposer,
      $$PreferenceSignalsTableAnnotationComposer,
      $$PreferenceSignalsTableCreateCompanionBuilder,
      $$PreferenceSignalsTableUpdateCompanionBuilder,
      (PreferenceSignalRow, $$PreferenceSignalsTableReferences),
      PreferenceSignalRow,
      PrefetchHooks Function({bool mealRecordId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RestaurantsTableTableManager get restaurants =>
      $$RestaurantsTableTableManager(_db, _db.restaurants);
  $$FoodItemsTableTableManager get foodItems =>
      $$FoodItemsTableTableManager(_db, _db.foodItems);
  $$MealRecordsTableTableManager get mealRecords =>
      $$MealRecordsTableTableManager(_db, _db.mealRecords);
  $$UserPreferencesTableTableManager get userPreferences =>
      $$UserPreferencesTableTableManager(_db, _db.userPreferences);
  $$VoteRoomsTableTableManager get voteRooms =>
      $$VoteRoomsTableTableManager(_db, _db.voteRooms);
  $$VoteOptionsTableTableManager get voteOptions =>
      $$VoteOptionsTableTableManager(_db, _db.voteOptions);
  $$VoteRecordsTableTableManager get voteRecords =>
      $$VoteRecordsTableTableManager(_db, _db.voteRecords);
  $$RecommendationRejectionsTableTableManager get recommendationRejections =>
      $$RecommendationRejectionsTableTableManager(
        _db,
        _db.recommendationRejections,
      );
  $$CloudSyncLogsTableTableManager get cloudSyncLogs =>
      $$CloudSyncLogsTableTableManager(_db, _db.cloudSyncLogs);
  $$CloudConflictsTableTableManager get cloudConflicts =>
      $$CloudConflictsTableTableManager(_db, _db.cloudConflicts);
  $$PreferenceSignalsTableTableManager get preferenceSignals =>
      $$PreferenceSignalsTableTableManager(_db, _db.preferenceSignals);
}
