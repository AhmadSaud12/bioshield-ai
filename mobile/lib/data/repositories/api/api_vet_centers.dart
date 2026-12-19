import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/vet_center.dart';

class ApiVetCentersRepository {
  final ApiClient client;

  ApiVetCentersRepository(this.client);

  Future<List<VetCenter>> getVetCenters({bool activeOnly = true}) async {
    final response = await client.get('/api/vet-centers', queryParams: {'activeOnly': '$activeOnly'});
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => VetCenter(
        id: e['id'] as String,
        name: e['name'] as String,
        address: e['address'] as String?,
        phone: e['phone'] as String?,
        email: e['email'] as String?,
        latitude: (e['latitude'] as num?)?.toDouble(),
        longitude: (e['longitude'] as num?)?.toDouble(),
        isActive: e['isActive'] as bool? ?? true,
      )).toList();
    }
    throw Exception('Failed to load vet centers');
  }
}
