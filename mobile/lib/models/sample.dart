class Sample {
  final String id;
  final String animalId;
  final String type;
  final String? notes;
  final String collectedBy;
  final DateTime collectedAt;
  final String status;
  final String? labId;
  final String? referralId;

  Sample({
    required this.id,
    required this.animalId,
    required this.type,
    this.notes,
    required this.collectedBy,
    required this.collectedAt,
    required this.status,
    this.labId,
    this.referralId,
  });
}
