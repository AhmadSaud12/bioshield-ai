import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/movement_event.dart';

class ApiMovementEventsRepository {
  final ApiClient client;

  ApiMovementEventsRepository(this.client);

  Future<List<MovementEvent>> getEvents({String? entityId, String? eventType}) async {
    final params = <String, String>{};
    if (entityId != null) params['entityId'] = entityId;
    if (eventType != null) params['eventType'] = eventType;

    final response = await client.get('/api/movement-events', queryParams: params.isEmpty ? null : params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => MovementEvent(
        id: e['id'] as String,
        entityType: e['entityType'] as String,
        entityId: e['entityId'] as String,
        eventType: e['eventType'] as String,
        quantity: e['quantity'] as int,
        source: e['source'] as String?,
        destination: e['destination'] as String?,
        eventDate: DateTime.parse(e['eventDate'] as String),
        notes: e['notes'] as String?,
        createdAt: DateTime.parse(e['createdAt'] as String),
        recordedBy: e['recordedBy'] as String,
      )).toList();
    }
    throw Exception('Failed to load movement events');
  }

  Future<MovementEvent> createEvent(Map<String, dynamic> payload) async {
    final response = await client.post('/api/movement-events', payload);
    if (response.statusCode == 201) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return MovementEvent(
        id: e['id'] as String,
        entityType: e['entityType'] as String,
        entityId: e['entityId'] as String,
        eventType: e['eventType'] as String,
        quantity: e['quantity'] as int,
        source: e['source'] as String?,
        destination: e['destination'] as String?,
        eventDate: DateTime.parse(e['eventDate'] as String),
        notes: e['notes'] as String?,
        createdAt: DateTime.parse(e['createdAt'] as String),
        recordedBy: e['recordedBy'] as String,
      );
    }
    throw Exception('Failed to create movement event');
  }
}
