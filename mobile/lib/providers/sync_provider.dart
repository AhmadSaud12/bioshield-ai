import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/logs_repository.dart';
import '../data/repositories/movement_events_repository.dart';
import '../data/repositories/sheds_flocks_repository.dart';
import '../data/repositories/sync_queue_repository.dart';
import '../data/models/sync_queue_item.dart';
import '../data/database/app_database.dart';
import 'connectivity_provider.dart';
import 'database_provider.dart';

final syncServiceProvider = Provider<SyncService>((ref) {
  final db = ref.watch(databaseProvider).value;
  if (db == null) throw Exception('Database not initialized');

  final logsRepo = LogsRepository(db);
  final eventsRepo = MovementEventsRepository(db);
  final shedsRepo = ShedsFlocksRepository(db);
  final syncRepo = SyncQueueRepository(db);
  final connectivity = ref.watch(connectivityProvider);

  return SyncService(
    logsRepo: logsRepo,
    eventsRepo: eventsRepo,
    shedsRepo: shedsRepo,
    syncRepo: syncRepo,
    connectivity: connectivity,
  );
});

class SyncService {
  final LogsRepository logsRepo;
  final MovementEventsRepository eventsRepo;
  final ShedsFlocksRepository shedsRepo;
  final SyncQueueRepository syncRepo;
  final ConnectivityStatus connectivity;

  SyncService({
    required this.logsRepo,
    required this.eventsRepo,
    required this.shedsRepo,
    required this.syncRepo,
    required this.connectivity,
  });

  Future<void> enqueueLog({
    required String type,
    required String category,
    String? description,
    int? shedId,
    int? flockId,
    String? severity,
    String? photoPath,
  }) async {
    final logId = await logsRepo.createLog(
      type: type,
      category: category,
      description: description,
      shedId: shedId,
      flockId: flockId,
      severity: severity,
      photoPath: photoPath,
    );

    int priority = 3;
    if (type == 'alert') priority = 1;
    else if (category == 'mortality') priority = 2;
    else if (photoPath != null) priority = 4;

    await syncRepo.enqueue(
      entityTable: 'logs',
      recordId: logId,
      operation: 'create',
      priority: priority,
      payload: jsonEncode({'id': logId, 'type': type, 'category': category}),
    );
  }

  Future<void> processQueue() async {
    if (connectivity != ConnectivityStatus.online) return;
    
    while (true) {
      final item = await syncRepo.getNextPendingItem();
      if (item == null) break;
      
      try {
        bool success = false;
        if (item.entityTable == 'logs') {
          success = await _syncLog(item);
        } else if (item.entityTable == 'movement_events') {
          success = await _syncEvent(item);
        } else if (item.entityTable == 'sheds_flocks') {
          success = await _syncShed(item);
        }
        
        if (success) {
          await syncRepo.markItemProcessed(item.id!);
        } else {
          await syncRepo.markItemFailed(item.id!, 'Sync failed');
        }
      } catch (e) {
        await syncRepo.markItemFailed(item.id!, e.toString());
      }
    }
  }

  Future<bool> _syncLog(SyncQueueItem item) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  Future<bool> _syncEvent(SyncQueueItem item) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  Future<bool> _syncShed(SyncQueueItem item) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }
}
