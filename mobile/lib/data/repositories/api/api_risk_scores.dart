import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/risk_score.dart';

class ApiRiskScoresRepository {
  final ApiClient client;

  ApiRiskScoresRepository(this.client);

  Future<List<RiskScore>> getRiskScores({String? entityType, String? entityId}) async {
    final params = <String, String>{};
    if (entityType != null) params['entityType'] = entityType;
    if (entityId != null) params['entityId'] = entityId;

    final response = await client.get('/api/risk-scores', queryParams: params.isEmpty ? null : params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => RiskScore(
        id: e['id'] as String,
        entityType: e['entityType'] as String,
        entityId: e['entityId'] as String,
        score: (e['score'] as num).toDouble(),
        level: e['level'] as String,
        factors: e['factors'] as String?,
        calculatedAt: DateTime.parse(e['calculatedAt'] as String),
      )).toList();
    }
    throw Exception('Failed to load risk scores');
  }
}
