import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/zone.dart';

class ApiZonesRepository {
  final ApiClient client;

  ApiZonesRepository(this.client);

  Future<List<Zone>> getZones({String? farmId}) async {
    final response = await client.get('/api/zones', queryParams: farmId != null ? {'farmId': farmId} : null);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Zone(
        id: e['id'] as String,
        name: e['name'] as String,
        description: e['description'] as String?,
        latitude: (e['latitude'] as num?)?.toDouble(),
        longitude: (e['longitude'] as num?)?.toDouble(),
        color: e['color'] as String?,
        farmId: e['farmId'] as String,
        createdAt: DateTime.parse(e['createdAt'] as String),
      )).toList();
    }
    throw Exception('Failed to load zones');
  }

  Future<Zone> getZone(String id) async {
    final response = await client.get('/api/zones/$id');
    if (response.statusCode == 200) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return Zone(
        id: e['id'] as String,
        name: e['name'] as String,
        description: e['description'] as String?,
        latitude: (e['latitude'] as num?)?.toDouble(),
        longitude: (e['longitude'] as num?)?.toDouble(),
        color: e['color'] as String?,
        farmId: e['farmId'] as String,
        createdAt: DateTime.parse(e['createdAt'] as String),
      );
    }
    throw Exception('Failed to load zone');
  }
}
