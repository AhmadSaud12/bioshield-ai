class Vaccination {
  final String id;
  final String animalId;
  final String vaccineName;
  final DateTime administeredAt;
  final DateTime? nextDue;
  final String? batchNumber;
  final String? notes;
  final String administeredBy;

  Vaccination({
    required this.id,
    required this.animalId,
    required this.vaccineName,
    required this.administeredAt,
    this.nextDue,
    this.batchNumber,
    this.notes,
    required this.administeredBy,
  });
}
