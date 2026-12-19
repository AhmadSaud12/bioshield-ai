import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/disease_trend.dart';

class ApiDiseaseTrendsRepository {
  final ApiClient client;

  ApiDiseaseTrendsRepository(this.client);

  Future<List<DiseaseTrend>> getTrends({String? zoneId, String? disease}) async {
    final params = <String, String>{};
    if (zoneId != null) params['zoneId'] = zoneId;
    if (disease != null) params['disease'] = disease;

    final response = await client.get('/api/disease-trends', queryParams: params.isEmpty ? null : params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => DiseaseTrend(
        id: e['id'] as String,
        disease: e['disease'] as String,
        zoneId: e['zoneId'] as String,
        cases: e['cases'] as int,
        periodStart: DateTime.parse(e['periodStart'] as String),
        periodEnd: DateTime.parse(e['periodEnd'] as String),
        notes: e['notes'] as String?,
      )).toList();
    }
    throw Exception('Failed to load disease trends');
  }
}
