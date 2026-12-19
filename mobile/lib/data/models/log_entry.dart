import 'package:drift/drift.dart';

class LogEntry {
  final int? id;
  final String type;
  final String category;
  final String? description;
  final int? shedId;
  final int? flockId;
  final String? severity;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int syncStatus;
  final String localId;
  final String? photoPath;

  LogEntry({
    this.id,
    required this.type,
    required this.category,
    this.description,
    this.shedId,
    this.flockId,
    this.severity,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.localId,
    this.photoPath,
  });
}
