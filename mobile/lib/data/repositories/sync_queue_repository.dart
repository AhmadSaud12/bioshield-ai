import 'package:bioshield_ai/data/database/app_database.dart';
import 'package:bioshield_ai/data/models/sync_queue_item.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class SyncQueueRepository {
  final AppDatabase db;
  final Uuid _uuid = const Uuid();

  SyncQueueRepository(this.db);

  Future<List<SyncQueueItem>> getQueueItems() async {
    final items = await db.syncQueueDao.getQueueItems();
    return items.map((s) => SyncQueueItem(
      id: s.id,
      entityTable: s.entityTable,
      recordId: s.recordId,
      operation: s.operation,
      priority: s.priority,
      payload: s.payload,
      createdAt: s.createdAt,
      retryCount: s.retryCount,
      lastError: s.lastError,
    )).toList();
  }

  Future<SyncQueueItem?> getNextPendingItem() async {
    final item = await db.syncQueueDao.getNextPendingItem();
    if (item == null) return null;
    return SyncQueueItem(
      id: item.id,
      entityTable: item.entityTable,
      recordId: item.recordId,
      operation: item.operation,
      priority: item.priority,
      payload: item.payload,
      createdAt: item.createdAt,
      retryCount: item.retryCount,
      lastError: item.lastError,
    );
  }

  Future<int> enqueue({
    required String entityTable,
    required int recordId,
    required String operation,
    required int priority,
    required String payload,
  }) async {
    final now = DateTime.now();
    final item = SyncQueueItem(
      entityTable: entityTable,
      recordId: recordId,
      operation: operation,
      priority: priority,
      payload: payload,
      createdAt: now,
      retryCount: 0,
    );
    return db.syncQueueDao.insertQueueItem(SyncQueueCompanion.insert(
      entityTable: item.entityTable,
      recordId: item.recordId,
      operation: item.operation,
      priority: item.priority,
      payload: item.payload,
      createdAt: item.createdAt,
      retryCount: item.retryCount,
    ));
  }

  Future<void> markItemProcessed(int id) async {
    await db.syncQueueDao.deleteQueueItem(id);
  }

  Future<void> markItemFailed(int id, String error) async {
    await db.syncQueueDao.incrementRetryCount(id);
  }

  Future<int> clearQueue() => db.syncQueueDao.clearQueue();

  Future<List<SyncQueueItem>> getPendingItems() async {
    final items = await db.syncQueueDao.getPendingItems();
    return items.map((s) => SyncQueueItem(
      id: s.id,
      entityTable: s.entityTable,
      recordId: s.recordId,
      operation: s.operation,
      priority: s.priority,
      payload: s.payload,
      createdAt: s.createdAt,
      retryCount: s.retryCount,
      lastError: s.lastError,
    )).toList();
  }
}
