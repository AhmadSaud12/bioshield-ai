import 'package:drift/drift.dart';

class ShedFlock {
  final int? id;
  final String shedName;
  final String shedCode;
  final String? location;
  final double? latitude;
  final double? longitude;
  final String? flockSpecies;
  final int initialCount;
  final int currentCount;
  final DateTime createdAt;
  final int syncStatus;
  final String localId;

  ShedFlock({
    this.id,
    required this.shedName,
    required this.shedCode,
    this.location,
    this.latitude,
    this.longitude,
    this.flockSpecies,
    required this.initialCount,
    required this.currentCount,
    required this.createdAt,
    required this.syncStatus,
    required this.localId,
  });
}
