import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../../../core/services/place_search_service.dart';
import 'app_database.dart';
import 'data_management_service.dart';
import 'repositories.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final appBootstrapProvider = FutureProvider<void>((ref) async {
  final database = ref.watch(appDatabaseProvider);
  await database.seedIfNeeded();
});

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepository(ref.watch(appDatabaseProvider));
});

final mealRecordRepositoryProvider = Provider<MealRecordRepository>((ref) {
  return MealRecordRepository(ref.watch(appDatabaseProvider));
});

final preferenceRepositoryProvider = Provider<PreferenceRepository>((ref) {
  return PreferenceRepository(ref.watch(appDatabaseProvider));
});

final voteRepositoryProvider = Provider<VoteRepository>((ref) {
  return VoteRepository(ref.watch(appDatabaseProvider));
});

final cloudSyncLogRepositoryProvider = Provider<CloudSyncLogRepository>((ref) {
  return CloudSyncLogRepository(ref.watch(appDatabaseProvider));
});

final cloudConflictRepositoryProvider = Provider<CloudConflictRepository>((
  ref,
) {
  return CloudConflictRepository(ref.watch(appDatabaseProvider));
});

final dataExportServiceProvider = Provider<DataExportService>((ref) {
  return DataExportService(ref.watch(appDatabaseProvider));
});

final dataMaintenanceServiceProvider = Provider<DataMaintenanceService>((ref) {
  return DataMaintenanceService(ref.watch(appDatabaseProvider));
});

final restaurantSourceProvider = Provider<RestaurantSource>((ref) {
  return PreferenceAwareRestaurantSource(Dio(), ref.watch(appDatabaseProvider));
});

final placeSearchServiceProvider = Provider<PlaceSearchService>((ref) {
  return PlaceSearchService(ref.watch(restaurantSourceProvider));
});
