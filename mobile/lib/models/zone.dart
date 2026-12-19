class Zone {
  final String id;
  final String name;
  final String? description;
  final double? latitude;
  final double? longitude;
  final String? color;
  final String farmId;
  final DateTime createdAt;

  Zone({
    required this.id,
    required this.name,
    this.description,
    this.latitude,
    this.longitude,
    this.color,
    required this.farmId,
    required this.createdAt,
  });
}
