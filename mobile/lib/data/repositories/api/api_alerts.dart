import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/alert.dart';

class ApiAlertsRepository {
  final ApiClient client;

  ApiAlertsRepository(this.client);

  Future<List<Alert>> getAlerts({bool unreadOnly = false}) async {
    final response = await client.get('/api/alerts', queryParams: {'unreadOnly': '$unreadOnly'});
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Alert(
        id: e['id'] as String,
        title: e['title'] as String,
        body: e['body'] as String,
        severity: e['severity'] as String,
        entityId: e['entityId'] as String?,
        createdAt: DateTime.parse(e['createdAt'] as String),
        isRead: e['isRead'] as bool? ?? false,
      )).toList();
    }
    throw Exception('Failed to load alerts');
  }
}
