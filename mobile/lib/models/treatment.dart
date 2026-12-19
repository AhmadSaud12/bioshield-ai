class Treatment {
  final String id;
  final String animalId;
  final String diagnosis;
  final String? medication;
  final String? dosage;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? outcome;
  final String prescribedBy;

  Treatment({
    required this.id,
    required this.animalId,
    required this.diagnosis,
    this.medication,
    this.dosage,
    required this.startedAt,
    this.endedAt,
    this.outcome,
    required this.prescribedBy,
  });
}
