class Advisory {
  final String id;
  final String title;
  final String body;
  final String severity;
  final DateTime issuedAt;
  final DateTime? expiresAt;
  final bool isActive;

  Advisory({
    required this.id,
    required this.title,
    required this.body,
    required this.severity,
    required this.issuedAt,
    this.expiresAt,
    this.isActive = true,
  });
}
