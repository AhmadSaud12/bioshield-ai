import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/lab_referral.dart';

class ApiLabReferralsRepository {
  final ApiClient client;

  ApiLabReferralsRepository(this.client);

  Future<List<LabReferral>> getReferrals({String? sampleId, String? status}) async {
    final params = <String, String>{};
    if (sampleId != null) params['sampleId'] = sampleId;
    if (status != null) params['status'] = status;

    final response = await client.get('/api/lab-referrals', queryParams: params.isEmpty ? null : params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => LabReferral(
        id: e['id'] as String,
        sampleId: e['sampleId'] as String,
        labId: e['labId'] as String,
        status: e['status'] as String,
        notes: e['notes'] as String?,
        createdAt: DateTime.parse(e['createdAt'] as String),
        updatedAt: e['updatedAt'] != null ? DateTime.parse(e['updatedAt'] as String) : null,
      )).toList();
    }
    throw Exception('Failed to load referrals');
  }

  Future<LabReferral> createReferral(Map<String, dynamic> payload) async {
    final response = await client.post('/api/lab-referrals', payload);
    if (response.statusCode == 201) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return LabReferral(
        id: e['id'] as String,
        sampleId: e['sampleId'] as String,
        labId: e['labId'] as String,
        status: e['status'] as String,
        notes: e['notes'] as String?,
        createdAt: DateTime.parse(e['createdAt'] as String),
        updatedAt: e['updatedAt'] != null ? DateTime.parse(e['updatedAt'] as String) : null,
      );
    }
    throw Exception('Failed to create referral');
  }
}
