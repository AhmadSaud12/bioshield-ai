import 'package:bioshield_ai/data/database/app_database.dart';
import 'package:bioshield_ai/data/models/log_entry.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class LogsRepository {
  final AppDatabase db;
  final Uuid _uuid = const Uuid();

  LogsRepository(this.db);

  Future<List<LogEntry>> getAllLogs() async {
    final logs = await db.logsDao.getAllLogs();
    return logs.map((l) => LogEntry(
      id: l.id,
      type: l.type,
      category: l.category,
      description: l.description,
      shedId: l.shedId,
      flockId: l.flockId,
      severity: l.severity,
      createdAt: l.createdAt,
      updatedAt: l.updatedAt,
      syncStatus: l.syncStatus,
      localId: l.localId,
      photoPath: l.photoPath,
    )).toList();
  }

  Future<LogEntry?> getLogById(int id) async {
    final log = await db.logsDao.getLogById(id);
    if (log == null) return null;
    return LogEntry(
      id: log.id,
      type: log.type,
      category: log.category,
      description: log.description,
      shedId: log.shedId,
      flockId: log.flockId,
      severity: log.severity,
      createdAt: log.createdAt,
      updatedAt: log.updatedAt,
      syncStatus: log.syncStatus,
      localId: log.localId,
      photoPath: log.photoPath,
    );
  }

  Future<int> createLog({
    required String type,
    required String category,
    String? description,
    int? shedId,
    int? flockId,
    String? severity,
    String? photoPath,
  }) async {
    final now = DateTime.now();
    final localId = _uuid.v4();
    return db.logsDao.insertLog(LogsCompanion.insert(
      type: type,
      category: category,
      description: Value(description),
      shedId: Value(shedId),
      flockId: Value(flockId),
      severity: Value(severity),
      createdAt: now,
      updatedAt: now,
      syncStatus: 0,
      localId: localId,
      photoPath: Value(photoPath),
    ));
  }

  Future<void> markAsSynced(int id) async {
    final log = await db.logsDao.getLogById(id);
    if (log != null) {
      await db.logsDao.updateLog(LogsCompanion(
        id: Value(log.id),
        type: Value(log.type),
        category: Value(log.category),
        description: Value(log.description),
        shedId: Value(log.shedId),
        flockId: Value(log.flockId),
        severity: Value(log.severity),
        createdAt: Value(log.createdAt),
        updatedAt: Value(DateTime.now()),
        syncStatus: Value(1),
        localId: Value(log.localId),
        photoPath: Value(log.photoPath),
      ));
    }
  }
}
