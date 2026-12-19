import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';
import 'tables.dart';

part 'app_database.g.dart';

class LogsDao {
  final _$AppDatabase db;
  LogsDao(this.db);

  Future<List<Log>> getAllLogs() => db.managers.logs.get();

  Future<Log?> getLogById(int id) => (db.managers.logs.filter((l) => l.id.equals(id)).getSingleOrNull());

  Future<int> insertLog(LogsCompanion entry) => db.managers.logs.create((c) => entry);

  Future<int> updateLog(LogsCompanion entry) => db.managers.logs.update((c) => entry);

  Future<int> deleteLog(int id) => db.managers.logs.filter((l) => l.id.equals(id)).delete();

  Future<List<Log>> getUnsyncedLogs() => (db.managers.logs.filter((l) => l.syncStatus.equals(0)).get());

  Future<List<Log>> getLogsByShed(int shedId) => (db.managers.logs.filter((l) => l.shedId.equals(shedId)).get());
}

class MovementEventsDao {
  final _$AppDatabase db;
  MovementEventsDao(this.db);

  Future<List<MovementEvent>> getAllEvents() => db.managers.movementEvents.get();

  Future<MovementEvent?> getEventById(int id) => (db.managers.movementEvents.filter((e) => e.id.equals(id)).getSingleOrNull());

  Future<int> insertEvent(MovementEventsCompanion entry) => db.managers.movementEvents.create((c) => entry);

  Future<int> updateEvent(MovementEventsCompanion entry) => db.managers.movementEvents.update((c) => entry);

  Future<int> deleteEvent(int id) => db.managers.movementEvents.filter((e) => e.id.equals(id)).delete();

  Future<List<MovementEvent>> getEventsByShed(int shedId) => (db.managers.movementEvents.filter((e) => e.shedId.equals(shedId)).get());

  Future<List<MovementEvent>> getUnsyncedEvents() => (db.managers.movementEvents.filter((e) => e.syncStatus.equals(0)).get());
}

class ShedsFlocksDao {
  final _$AppDatabase db;
  ShedsFlocksDao(this.db);

  Future<List<ShedsFlock>> getAllShedsFlocks() => db.managers.shedsFlocks.get();

  Future<ShedsFlock?> getById(int id) => (db.managers.shedsFlocks.filter((s) => s.id.equals(id)).getSingleOrNull());

  Future<ShedsFlock?> getShedByCode(String code) => (db.managers.shedsFlocks.filter((s) => s.shedCode.equals(code)).getSingleOrNull());

  Future<ShedsFlock?> getShedById(int id) => getById(id);

  Future<int> insert(ShedsFlocksCompanion entry) => db.managers.shedsFlocks.create((c) => entry);

  Future<int> insertShed(ShedsFlocksCompanion entry) => insert(entry);

  Future<int> update(ShedsFlocksCompanion entry) => db.managers.shedsFlocks.update((c) => entry);

  Future<int> updateShed(ShedsFlocksCompanion entry) => update(entry);

  Future<int> delete(int id) => db.managers.shedsFlocks.filter((s) => s.id.equals(id)).delete();

  Future<List<ShedsFlock>> getUnsynced() => (db.managers.shedsFlocks.filter((s) => s.syncStatus.equals(0)).get());
}

class SyncQueueDao {
  final _$AppDatabase db;
  SyncQueueDao(this.db);

  Future<List<SyncQueueData>> getQueueItems() => db.managers.syncQueue.get();

  Future<SyncQueueData?> getNextPendingItem() {
    return db.managers.syncQueue.filter((s) => s.retryCount.isSmallerThan(5)).orderBy((o) => o.priority.asc()).getSingleOrNull();
  }

  Future<int> insertQueueItem(SyncQueueCompanion entry) => db.managers.syncQueue.create((c) => entry);

  Future<bool> updateQueueItem(SyncQueueCompanion entry) => db.managers.syncQueue.replace(entry);

  Future<int> deleteQueueItem(int id) => db.managers.syncQueue.filter((s) => s.id.equals(id)).delete();

  Future<int> incrementRetryCount(int id) async {
    final item = await (db.managers.syncQueue.filter((s) => s.id.equals(id)).getSingle());
    return db.managers.syncQueue.update((c) => SyncQueueCompanion(
      id: Value(item.id),
      entityTable: Value(item.entityTable),
      recordId: Value(item.recordId),
      operation: Value(item.operation),
      priority: Value(item.priority),
      payload: Value(item.payload),
      createdAt: Value(item.createdAt),
      retryCount: Value(item.retryCount + 1),
      lastError: const Value(null),
    ));
  }

  Future<List<SyncQueueData>> getPendingItems() => (db.managers.syncQueue.filter((s) => s.retryCount.isSmallerThan(5)).get());

  Future<int> clearQueue() => db.managers.syncQueue.delete();
}

@DriftDatabase(tables: [Logs, MovementEvents, ShedsFlocks, SyncQueue])
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;

  static Future<AppDatabase> create() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = p.join(directory.path, 'bioshield_ai.db');

    await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    final db = NativeDatabase(File(path));

    return AppDatabase(db);
  }

  late final LogsDao logsDao = LogsDao(this);
  late final MovementEventsDao movementEventsDao = MovementEventsDao(this);
  late final ShedsFlocksDao shedsFlocksDao = ShedsFlocksDao(this);
  late final SyncQueueDao syncQueueDao = SyncQueueDao(this);
}
