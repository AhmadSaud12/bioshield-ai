import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/treatment.dart';

class ApiTreatmentsRepository {
  final ApiClient client;

  ApiTreatmentsRepository(this.client);

  Future<List<Treatment>> getTreatments({String? animalId}) async {
    final params = animalId != null ? {'animalId': animalId} : null;
    final response = await client.get('/api/treatments', queryParams: params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Treatment(
        id: e['id'] as String,
        animalId: e['animalId'] as String,
        diagnosis: e['diagnosis'] as String,
        medication: e['medication'] as String?,
        dosage: e['dosage'] as String?,
        startedAt: DateTime.parse(e['startedAt'] as String),
        endedAt: e['endedAt'] != null ? DateTime.parse(e['endedAt'] as String) : null,
        outcome: e['outcome'] as String?,
        prescribedBy: e['prescribedBy'] as String,
      )).toList();
    }
    throw Exception('Failed to load treatments');
  }

  Future<Treatment> createTreatment(Map<String, dynamic> payload) async {
    final response = await client.post('/api/treatments', payload);
    if (response.statusCode == 201) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return Treatment(
        id: e['id'] as String,
        animalId: e['animalId'] as String,
        diagnosis: e['diagnosis'] as String,
        medication: e['medication'] as String?,
        dosage: e['dosage'] as String?,
        startedAt: DateTime.parse(e['startedAt'] as String),
        endedAt: e['endedAt'] != null ? DateTime.parse(e['endedAt'] as String) : null,
        outcome: e['outcome'] as String?,
        prescribedBy: e['prescribedBy'] as String,
      );
    }
    throw Exception('Failed to create treatment');
  }
}
