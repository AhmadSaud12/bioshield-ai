import 'package:drift/drift.dart';

class MovementEvent {
  final int? id;
  final int shedId;
  final int flockId;
  final String eventType;
  final int quantity;
  final String? sourceShed;
  final String? destinationShed;
  final DateTime eventDate;
  final String? notes;
  final DateTime createdAt;
  final int syncStatus;
  final String localId;

  MovementEvent({
    this.id,
    required this.shedId,
    required this.flockId,
    required this.eventType,
    required this.quantity,
    this.sourceShed,
    this.destinationShed,
    required this.eventDate,
    this.notes,
    required this.createdAt,
    required this.syncStatus,
    required this.localId,
  });
}
