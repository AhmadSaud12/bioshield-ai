import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/advisory.dart';

class ApiAdvisoriesRepository {
  final ApiClient client;

  ApiAdvisoriesRepository(this.client);

  Future<List<Advisory>> getAdvisories({bool activeOnly = true}) async {
    final response = await client.get('/api/advisories', queryParams: {'activeOnly': '$activeOnly'});
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Advisory(
        id: e['id'] as String,
        title: e['title'] as String,
        body: e['body'] as String,
        severity: e['severity'] as String,
        issuedAt: DateTime.parse(e['issuedAt'] as String),
        expiresAt: e['expiresAt'] != null ? DateTime.parse(e['expiresAt'] as String) : null,
        isActive: e['isActive'] as bool? ?? true,
      )).toList();
    }
    throw Exception('Failed to load advisories');
  }
}
