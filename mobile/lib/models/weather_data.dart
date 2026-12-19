class WeatherData {
  final String id;
  final String zoneId;
  final double temperature;
  final double humidity;
  final double? rainfallMm;
  final String? windDirection;
  final double? windSpeedKmh;
  final DateTime recordedAt;

  WeatherData({
    required this.id,
    required this.zoneId,
    required this.temperature,
    required this.humidity,
    this.rainfallMm,
    this.windDirection,
    this.windSpeedKmh,
    required this.recordedAt,
  });
}
