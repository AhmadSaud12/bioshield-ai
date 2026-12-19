import 'package:bioshield_ai/data/database/app_database.dart';
import 'package:bioshield_ai/data/models/shed_flock.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class ShedsFlocksRepository {
  final AppDatabase db;
  final Uuid _uuid = const Uuid();

  ShedsFlocksRepository(this.db);

  Future<List<ShedFlock>> getAllSheds() async {
    final sheds = await db.shedsFlocksDao.getAllShedsFlocks();
    return sheds.map((s) => ShedFlock(
      id: s.id,
      shedName: s.shedName,
      shedCode: s.shedCode,
      location: s.location,
      latitude: s.latitude,
      longitude: s.longitude,
      flockSpecies: s.flockSpecies,
      initialCount: s.initialCount,
      currentCount: s.currentCount,
      createdAt: s.createdAt,
      syncStatus: s.syncStatus,
      localId: s.localId,
    )).toList();
  }

  Future<ShedFlock?> getShedByCode(String code) async {
    final shed = await db.shedsFlocksDao.getShedByCode(code);
    if (shed == null) return null;
    return ShedFlock(
      id: shed.id,
      shedName: shed.shedName,
      shedCode: shed.shedCode,
      location: shed.location,
      latitude: shed.latitude,
      longitude: shed.longitude,
      flockSpecies: shed.flockSpecies,
      initialCount: shed.initialCount,
      currentCount: shed.currentCount,
      createdAt: shed.createdAt,
      syncStatus: shed.syncStatus,
      localId: shed.localId,
    );
  }

  Future<int> createShed({
    required String shedName,
    required String shedCode,
    String? location,
    double? latitude,
    double? longitude,
    String? flockSpecies,
    required int initialCount,
    int currentCount = 0,
  }) async {
    final now = DateTime.now();
    final localId = _uuid.v4();
    return db.shedsFlocksDao.insertShed(ShedsFlocksCompanion.insert(
      shedName: shedName,
      shedCode: shedCode,
      location: Value(location),
      latitude: Value(latitude),
      longitude: Value(longitude),
      flockSpecies: Value(flockSpecies),
      initialCount: initialCount,
      currentCount: currentCount,
      createdAt: now,
      syncStatus: 0,
      localId: localId,
    ));
  }

  Future<void> markAsSynced(int id) async {
    final shed = await db.shedsFlocksDao.getShedById(id);
    if (shed != null) {
      await db.shedsFlocksDao.updateShed(ShedsFlocksCompanion(
        id: Value(shed.id),
        shedName: Value(shed.shedName),
        shedCode: Value(shed.shedCode),
        location: Value(shed.location),
        latitude: Value(shed.latitude),
        longitude: Value(shed.longitude),
        flockSpecies: Value(shed.flockSpecies),
        initialCount: Value(shed.initialCount),
        currentCount: Value(shed.currentCount),
        createdAt: Value(shed.createdAt),
        syncStatus: Value(1),
        localId: Value(shed.localId),
      ));
    }
  }
}
