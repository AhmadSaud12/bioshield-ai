class Animal {
  final String id;
  final String type;
  final String? breed;
  final int? ageMonths;
  final String? sex;
  final String? earTag;
  final String status;
  final String? zoneId;
  final String? shedId;
  final String? herdId;
  final DateTime? lastHealthCheck;
  final DateTime createdAt;

  Animal({
    required this.id,
    required this.type,
    this.breed,
    this.ageMonths,
    this.sex,
    this.earTag,
    required this.status,
    this.zoneId,
    this.shedId,
    this.herdId,
    this.lastHealthCheck,
    required this.createdAt,
  });
}
