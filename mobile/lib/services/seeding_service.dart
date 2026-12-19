import 'package:bioshield_ai/core/constants/constants.dart';
import 'package:bioshield_ai/data/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class SeedingService {
  static final SeedingService _instance = SeedingService._internal();
  factory SeedingService() => _instance;
  SeedingService._internal();

  final Uuid _uuid = const Uuid();

  Future<void> seedIfEmpty(AppDatabase db) async {
    final shedCount = await db.shedsFlocksDao.getAllShedsFlocks();
    if (shedCount.isNotEmpty) return;

    await db.shedsFlocksDao.insertShed(ShedsFlocksCompanion.insert(
      shedName: 'Demo Shed A',
      shedCode: 'SHED-001',
      location: Value('Village Road, Block A'),
      latitude: Value(28.6139),
      longitude: Value(77.2090),
      flockSpecies: Value('Broiler'),
      initialCount: 1000,
      currentCount: 1000,
      createdAt: DateTime.now(),
      syncStatus: 0,
      localId: _uuid.v4(),
    ));

    await db.shedsFlocksDao.insertShed(ShedsFlocksCompanion.insert(
      shedName: 'Demo Shed B',
      shedCode: 'SHED-002',
      location: Value('Village Road, Block B'),
      latitude: Value(28.6145),
      longitude: Value(77.2095),
      flockSpecies: Value('Layer'),
      initialCount: 500,
      currentCount: 500,
      createdAt: DateTime.now(),
      syncStatus: 0,
      localId: _uuid.v4(),
    ));

    await db.logsDao.insertLog(LogsCompanion.insert(
      type: 'routine',
      category: 'feeding',
      description: Value('Morning feed completed for Demo Shed A'),
      shedId: Value(1),
      flockId: Value(1),
      severity: Value('info'),
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
      syncStatus: 0,
      localId: _uuid.v4(),
      photoPath: Value(null),
    ));

    await db.logsDao.insertLog(LogsCompanion.insert(
      type: 'routine',
      category: 'watering',
      description: Value('Water supply checked for Demo Shed B'),
      shedId: Value(2),
      flockId: Value(2),
      severity: Value('info'),
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 4)),
      syncStatus: 0,
      localId: _uuid.v4(),
      photoPath: Value(null),
    ));

    await db.movementEventsDao.insertEvent(MovementEventsCompanion.insert(
      shedId: 1,
      flockId: 1,
      eventType: 'mortality',
      quantity: 5,
      sourceShed: Value(null),
      destinationShed: Value(null),
      eventDate: DateTime.now().subtract(const Duration(days: 1)),
      notes: Value('Daily mortality recorded'),
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      syncStatus: 0,
      localId: _uuid.v4(),
    ));
  }
}
