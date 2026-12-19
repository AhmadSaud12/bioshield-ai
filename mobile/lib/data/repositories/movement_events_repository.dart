import 'package:bioshield_ai/data/database/app_database.dart';
import 'package:bioshield_ai/data/models/movement_event.dart' as model;
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class MovementEventsRepository {
  final AppDatabase db;
  final Uuid _uuid = const Uuid();

  MovementEventsRepository(this.db);

  Future<List<model.MovementEvent>> getAllEvents() async {
    final events = await db.movementEventsDao.getAllEvents();
    return events.map((e) => model.MovementEvent(
      id: e.id,
      shedId: e.shedId,
      flockId: e.flockId,
      eventType: e.eventType,
      quantity: e.quantity,
      sourceShed: e.sourceShed,
      destinationShed: e.destinationShed,
      eventDate: e.eventDate,
      notes: e.notes,
      createdAt: e.createdAt,
      syncStatus: e.syncStatus,
      localId: e.localId,
    )).toList();
  }

  Future<model.MovementEvent?> getEventById(int id) async {
    final event = await db.movementEventsDao.getEventById(id);
    if (event == null) return null;
    return model.MovementEvent(
      id: event.id,
      shedId: event.shedId,
      flockId: event.flockId,
      eventType: event.eventType,
      quantity: event.quantity,
      sourceShed: event.sourceShed,
      destinationShed: event.destinationShed,
      eventDate: event.eventDate,
      notes: event.notes,
      createdAt: event.createdAt,
      syncStatus: event.syncStatus,
      localId: event.localId,
    );
  }

  Future<int> createEvent({
    required int shedId,
    required int flockId,
    required String eventType,
    required int quantity,
    String? sourceShed,
    String? destinationShed,
    required DateTime eventDate,
    String? notes,
  }) async {
    final now = DateTime.now();
    final localId = _uuid.v4();
    return db.movementEventsDao.insertEvent(MovementEventsCompanion.insert(
      shedId: shedId,
      flockId: flockId,
      eventType: eventType,
      quantity: quantity,
      sourceShed: Value(sourceShed),
      destinationShed: Value(destinationShed),
      eventDate: eventDate,
      notes: Value(notes),
      createdAt: now,
      syncStatus: 0,
      localId: localId,
    ));
  }

  Future<void> markAsSynced(int id) async {
    final event = await db.movementEventsDao.getEventById(id);
    if (event != null) {
      await db.movementEventsDao.updateEvent(MovementEventsCompanion(
        id: Value(event.id),
        shedId: Value(event.shedId),
        flockId: Value(event.flockId),
        eventType: Value(event.eventType),
        quantity: Value(event.quantity),
        sourceShed: Value(event.sourceShed),
        destinationShed: Value(event.destinationShed),
        eventDate: Value(event.eventDate),
        notes: Value(event.notes),
        createdAt: Value(event.createdAt),
        syncStatus: Value(1),
        localId: Value(event.localId),
      ));
    }
  }
}
