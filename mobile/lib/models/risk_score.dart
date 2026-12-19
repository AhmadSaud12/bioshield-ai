class RiskScore {
  final String id;
  final String entityType;
  final String entityId;
  final double score;
  final String level;
  final String? factors;
  final DateTime calculatedAt;

  RiskScore({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.score,
    required this.level,
    this.factors,
    required this.calculatedAt,
  });
}
