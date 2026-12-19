import 'package:drift/drift.dart';

class Logs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()();
  TextColumn get category => text()();
  TextColumn get description => text().nullable()();
  IntColumn get shedId => integer().nullable()();
  IntColumn get flockId => integer().nullable()();
  TextColumn get severity => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get syncStatus => integer()();
  TextColumn get localId => text()();
  TextColumn get photoPath => text().nullable()();
}

class MovementEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get shedId => integer()();
  IntColumn get flockId => integer()();
  TextColumn get eventType => text()();
  IntColumn get quantity => integer()();
  TextColumn get sourceShed => text().nullable()();
  TextColumn get destinationShed => text().nullable()();
  DateTimeColumn get eventDate => dateTime()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get syncStatus => integer()();
  TextColumn get localId => text()();
}

class ShedsFlocks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get shedName => text()();
  TextColumn get shedCode => text()();
  TextColumn get location => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get flockSpecies => text().nullable()();
  IntColumn get initialCount => integer()();
  IntColumn get currentCount => integer()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get syncStatus => integer()();
  TextColumn get localId => text()();
}

class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityTable => text()();
  IntColumn get recordId => integer()();
  TextColumn get operation => text()();
  IntColumn get priority => integer()();
  TextColumn get payload => text()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get retryCount => integer()();
  TextColumn get lastError => text().nullable()();

  @override
  String? get tableName => 'sync_queue';
}
