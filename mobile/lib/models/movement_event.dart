class MovementEvent {
  final String id;
  final String entityType;
  final String entityId;
  final String eventType;
  final int quantity;
  final String? source;
  final String? destination;
  final DateTime eventDate;
  final String? notes;
  final DateTime createdAt;
  final String recordedBy;

  MovementEvent({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.eventType,
    required this.quantity,
    this.source,
    this.destination,
    required this.eventDate,
    this.notes,
    required this.createdAt,
    required this.recordedBy,
  });
}
