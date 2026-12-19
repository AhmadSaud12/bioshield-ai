class Escalation {
  final String id;
  final String? animalId;
  final String? shedId;
  final String severity;
  final String? description;
  final String raisedBy;
  final DateTime createdAt;
  final String status;

  Escalation({
    required this.id,
    this.animalId,
    this.shedId,
    required this.severity,
    this.description,
    required this.raisedBy,
    required this.createdAt,
    required this.status,
  });
}
