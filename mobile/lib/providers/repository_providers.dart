import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/data/database/app_database.dart';
import 'package:bioshield_ai/providers/database_provider.dart';
import 'package:bioshield_ai/data/repositories/logs_repository.dart';
import 'package:bioshield_ai/data/repositories/movement_events_repository.dart';
import 'package:bioshield_ai/data/repositories/sheds_flocks_repository.dart';
import 'package:bioshield_ai/data/repositories/sync_queue_repository.dart';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/data/repositories/api/api_zones.dart';
import 'package:bioshield_ai/data/repositories/api/api_animals.dart';
import 'package:bioshield_ai/data/repositories/api/api_samples.dart';
import 'package:bioshield_ai/data/repositories/api/api_lab_referrals.dart';
import 'package:bioshield_ai/data/repositories/api/api_escalations.dart';
import 'package:bioshield_ai/data/repositories/api/api_advisories.dart';
import 'package:bioshield_ai/data/repositories/api/api_weather.dart';
import 'package:bioshield_ai/data/repositories/api/api_disease_trends.dart';
import 'package:bioshield_ai/data/repositories/api/api_labs.dart';
import 'package:bioshield_ai/data/repositories/api/api_vet_centers.dart';
import 'package:bioshield_ai/data/repositories/api/api_risk_scores.dart';
import 'package:bioshield_ai/data/repositories/api/api_alerts.dart';
import 'package:bioshield_ai/data/repositories/api/api_vaccinations.dart';
import 'package:bioshield_ai/data/repositories/api/api_treatments.dart';
import 'package:bioshield_ai/data/repositories/api/api_movement_events.dart';

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final apiZonesRepositoryProvider = Provider<ApiZonesRepository>((ref) {
  return ApiZonesRepository(ref.watch(apiClientProvider));
});

final apiAnimalsRepositoryProvider = Provider<ApiAnimalsRepository>((ref) {
  return ApiAnimalsRepository(ref.watch(apiClientProvider));
});

final apiSamplesRepositoryProvider = Provider<ApiSamplesRepository>((ref) {
  return ApiSamplesRepository(ref.watch(apiClientProvider));
});

final apiLabReferralsRepositoryProvider = Provider<ApiLabReferralsRepository>((ref) {
  return ApiLabReferralsRepository(ref.watch(apiClientProvider));
});

final apiEscalationsRepositoryProvider = Provider<ApiEscalationsRepository>((ref) {
  return ApiEscalationsRepository(ref.watch(apiClientProvider));
});

final apiAdvisoriesRepositoryProvider = Provider<ApiAdvisoriesRepository>((ref) {
  return ApiAdvisoriesRepository(ref.watch(apiClientProvider));
});

final apiWeatherRepositoryProvider = Provider<ApiWeatherRepository>((ref) {
  return ApiWeatherRepository(ref.watch(apiClientProvider));
});

final apiDiseaseTrendsRepositoryProvider = Provider<ApiDiseaseTrendsRepository>((ref) {
  return ApiDiseaseTrendsRepository(ref.watch(apiClientProvider));
});

final apiLabsRepositoryProvider = Provider<ApiLabsRepository>((ref) {
  return ApiLabsRepository(ref.watch(apiClientProvider));
});

final apiVetCentersRepositoryProvider = Provider<ApiVetCentersRepository>((ref) {
  return ApiVetCentersRepository(ref.watch(apiClientProvider));
});

final apiRiskScoresRepositoryProvider = Provider<ApiRiskScoresRepository>((ref) {
  return ApiRiskScoresRepository(ref.watch(apiClientProvider));
});

final apiAlertsRepositoryProvider = Provider<ApiAlertsRepository>((ref) {
  return ApiAlertsRepository(ref.watch(apiClientProvider));
});

final apiVaccinationsRepositoryProvider = Provider<ApiVaccinationsRepository>((ref) {
  return ApiVaccinationsRepository(ref.watch(apiClientProvider));
});

final apiTreatmentsRepositoryProvider = Provider<ApiTreatmentsRepository>((ref) {
  return ApiTreatmentsRepository(ref.watch(apiClientProvider));
});

final apiMovementEventsRepositoryProvider = Provider<ApiMovementEventsRepository>((ref) {
  return ApiMovementEventsRepository(ref.watch(apiClientProvider));
});

final logsRepositoryProvider = Provider<LogsRepository>((ref) {
  final db = ref.watch(databaseProvider).value;
  if (db == null) throw Exception('Database not initialized');
  return LogsRepository(db);
});

final movementEventsRepositoryProvider = Provider<MovementEventsRepository>((ref) {
  final db = ref.watch(databaseProvider).value;
  if (db == null) throw Exception('Database not initialized');
  return MovementEventsRepository(db);
});

final shedsFlocksRepositoryProvider = Provider<ShedsFlocksRepository>((ref) {
  final db = ref.watch(databaseProvider).value;
  if (db == null) throw Exception('Database not initialized');
  return ShedsFlocksRepository(db);
});

final syncQueueRepositoryProvider = Provider<SyncQueueRepository>((ref) {
  final db = ref.watch(databaseProvider).value;
  if (db == null) throw Exception('Database not initialized');
  return SyncQueueRepository(db);
});
