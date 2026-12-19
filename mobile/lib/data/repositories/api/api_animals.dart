import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/animal.dart';

class ApiAnimalsRepository {
  final ApiClient client;

  ApiAnimalsRepository(this.client);

  Future<List<Animal>> getAnimals({String? zoneId, String? shedId, String? type}) async {
    final params = <String, String>{};
    if (zoneId != null) params['zoneId'] = zoneId;
    if (shedId != null) params['shedId'] = shedId;
    if (type != null) params['type'] = type;

    final response = await client.get('/api/animals', queryParams: params.isEmpty ? null : params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Animal(
        id: e['id'] as String,
        type: e['type'] as String,
        breed: e['breed'] as String?,
        ageMonths: e['ageMonths'] as int?,
        sex: e['sex'] as String?,
        earTag: e['earTag'] as String?,
        status: e['status'] as String,
        zoneId: e['zoneId'] as String?,
        shedId: e['shedId'] as String?,
        herdId: e['herdId'] as String?,
        lastHealthCheck: e['lastHealthCheck'] != null ? DateTime.parse(e['lastHealthCheck'] as String) : null,
        createdAt: DateTime.parse(e['createdAt'] as String),
      )).toList();
    }
    throw Exception('Failed to load animals');
  }

  Future<Animal> getAnimal(String id) async {
    final response = await client.get('/api/animals/$id');
    if (response.statusCode == 200) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return Animal(
        id: e['id'] as String,
        type: e['type'] as String,
        breed: e['breed'] as String?,
        ageMonths: e['ageMonths'] as int?,
        sex: e['sex'] as String?,
        earTag: e['earTag'] as String?,
        status: e['status'] as String,
        zoneId: e['zoneId'] as String?,
        shedId: e['shedId'] as String?,
        herdId: e['herdId'] as String?,
        lastHealthCheck: e['lastHealthCheck'] != null ? DateTime.parse(e['lastHealthCheck'] as String) : null,
        createdAt: DateTime.parse(e['createdAt'] as String),
      );
    }
    throw Exception('Failed to load animal');
  }
}
