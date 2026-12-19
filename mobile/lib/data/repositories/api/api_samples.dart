import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/sample.dart';

class ApiSamplesRepository {
  final ApiClient client;

  ApiSamplesRepository(this.client);

  Future<List<Sample>> getSamples({String? animalId, String? status}) async {
    final params = <String, String>{};
    if (animalId != null) params['animalId'] = animalId;
    if (status != null) params['status'] = status;

    final response = await client.get('/api/samples', queryParams: params.isEmpty ? null : params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Sample(
        id: e['id'] as String,
        animalId: e['animalId'] as String,
        type: e['type'] as String,
        notes: e['notes'] as String?,
        collectedBy: e['collectedBy'] as String,
        collectedAt: DateTime.parse(e['collectedAt'] as String),
        status: e['status'] as String,
        labId: e['labId'] as String?,
        referralId: e['referralId'] as String?,
      )).toList();
    }
    throw Exception('Failed to load samples');
  }

  Future<Sample> createSample(Map<String, dynamic> payload) async {
    final response = await client.post('/api/samples', payload);
    if (response.statusCode == 201) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return Sample(
        id: e['id'] as String,
        animalId: e['animalId'] as String,
        type: e['type'] as String,
        notes: e['notes'] as String?,
        collectedBy: e['collectedBy'] as String,
        collectedAt: DateTime.parse(e['collectedAt'] as String),
        status: e['status'] as String,
        labId: e['labId'] as String?,
        referralId: e['referralId'] as String?,
      );
    }
    throw Exception('Failed to create sample');
  }
}
