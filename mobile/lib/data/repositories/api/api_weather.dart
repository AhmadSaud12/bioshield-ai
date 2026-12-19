import 'dart:convert';
import 'package:bioshield_ai/services/api_client.dart';
import 'package:bioshield_ai/models/weather_data.dart';

class ApiWeatherRepository {
  final ApiClient client;

  ApiWeatherRepository(this.client);

  Future<List<WeatherData>> getWeather({String? zoneId}) async {
    final params = zoneId != null ? {'zoneId': zoneId} : null;
    final response = await client.get('/api/weather', queryParams: params);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => WeatherData(
        id: e['id'] as String,
        zoneId: e['zoneId'] as String,
        temperature: (e['temperature'] as num).toDouble(),
        humidity: (e['humidity'] as num).toDouble(),
        rainfallMm: (e['rainfallMm'] as num?)?.toDouble(),
        windDirection: e['windDirection'] as String?,
        windSpeedKmh: (e['windSpeedKmh'] as num?)?.toDouble(),
        recordedAt: DateTime.parse(e['recordedAt'] as String),
      )).toList();
    }
    throw Exception('Failed to load weather');
  }
}
