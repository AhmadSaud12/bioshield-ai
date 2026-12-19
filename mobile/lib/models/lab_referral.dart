class LabReferral {
  final String id;
  final String sampleId;
  final String labId;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;

  LabReferral({
    required this.id,
    required this.sampleId,
    required this.labId,
    required this.status,
    this.notes,
    required this.createdAt,
    this.updatedAt,
  });
}
