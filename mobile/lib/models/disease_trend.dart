class DiseaseTrend {
  final String id;
  final String disease;
  final String zoneId;
  final int cases;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String? notes;

  DiseaseTrend({
    required this.id,
    required this.disease,
    required this.zoneId,
    required this.cases,
    required this.periodStart,
    required this.periodEnd,
    this.notes,
  });
}
