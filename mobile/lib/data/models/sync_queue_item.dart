import 'package:drift/drift.dart';
import '../database/app_database.dart';

class SyncQueueItem {
  final int? id;
  final String entityTable;
  final int recordId;
  final String operation;
  final int priority;
  final String payload;
  final DateTime createdAt;
  final int retryCount;
  final String? lastError;

  SyncQueueItem({
    this.id,
    required this.entityTable,
    required this.recordId,
    required this.operation,
    required this.priority,
    required this.payload,
    required this.createdAt,
    required this.retryCount,
    this.lastError,
  });
}
