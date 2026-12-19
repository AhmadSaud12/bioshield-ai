import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/escalation.dart';

class ApiEscalationsRepository {
  final ApiClient client;

  ApiEscalationsRepository(this.client);

  Future<List<Escalation>> getEscalations({String? status, String? severity}) async {
    final params = <String, String>{};
    if (status != null) params['status'] = status;
    if (severity != null) params['severity'] = severity;

    final response = await client.get('/api/escalations', queryParams: params.isEmpty ? null : params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Escalation(
        id: e['id'] as String,
        animalId: e['animalId'] as String?,
        shedId: e['shedId'] as String?,
        severity: e['severity'] as String,
        description: e['description'] as String?,
        raisedBy: e['raisedBy'] as String,
        createdAt: DateTime.parse(e['createdAt'] as String),
        status: e['status'] as String,
      )).toList();
    }
    throw Exception('Failed to load escalations');
  }

  Future<Escalation> createEscalation(Map<String, dynamic> payload) async {
    final response = await client.post('/api/escalations', payload);
    if (response.statusCode == 201) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return Escalation(
        id: e['id'] as String,
        animalId: e['animalId'] as String?,
        shedId: e['shedId'] as String?,
        severity: e['severity'] as String,
        description: e['description'] as String?,
        raisedBy: e['raisedBy'] as String,
        createdAt: DateTime.parse(e['createdAt'] as String),
        status: e['status'] as String,
      );
    }
    throw Exception('Failed to create escalation');
  }
}
