import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/vaccination.dart';

class ApiVaccinationsRepository {
  final ApiClient client;

  ApiVaccinationsRepository(this.client);

  Future<List<Vaccination>> getVaccinations({String? animalId}) async {
    final params = animalId != null ? {'animalId': animalId} : null;
    final response = await client.get('/api/vaccinations', queryParams: params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Vaccination(
        id: e['id'] as String,
        animalId: e['animalId'] as String,
        vaccineName: e['vaccineName'] as String,
        administeredAt: DateTime.parse(e['administeredAt'] as String),
        nextDue: e['nextDue'] != null ? DateTime.parse(e['nextDue'] as String) : null,
        batchNumber: e['batchNumber'] as String?,
        notes: e['notes'] as String?,
        administeredBy: e['administeredBy'] as String,
      )).toList();
    }
    throw Exception('Failed to load vaccinations');
  }

  Future<Vaccination> createVaccination(Map<String, dynamic> payload) async {
    final response = await client.post('/api/vaccinations', payload);
    if (response.statusCode == 201) {
      final e = jsonDecode(response.body) as Map<String, dynamic>;
      return Vaccination(
        id: e['id'] as String,
        animalId: e['animalId'] as String,
        vaccineName: e['vaccineName'] as String,
        administeredAt: DateTime.parse(e['administeredAt'] as String),
        nextDue: e['nextDue'] != null ? DateTime.parse(e['nextDue'] as String) : null,
        batchNumber: e['batchNumber'] as String?,
        notes: e['notes'] as String?,
        administeredBy: e['administeredBy'] as String,
      );
    }
    throw Exception('Failed to create vaccination');
  }
}
