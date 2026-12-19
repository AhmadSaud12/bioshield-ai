class Alert {
  final String id;
  final String title;
  final String body;
  final String severity;
  final String? entityId;
  final DateTime createdAt;
  final bool isRead;

  Alert({
    required this.id,
    required this.title,
    required this.body,
    required this.severity,
    this.entityId,
    required this.createdAt,
    this.isRead = false,
  });
}
