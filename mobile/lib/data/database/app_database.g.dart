// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LogsTable extends Logs with TableInfo<$LogsTable, Log> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _shedIdMeta = const VerificationMeta('shedId');
  @override
  late final GeneratedColumn<int> shedId = GeneratedColumn<int>(
      'shed_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _flockIdMeta =
      const VerificationMeta('flockId');
  @override
  late final GeneratedColumn<int> flockId = GeneratedColumn<int>(
      'flock_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _severityMeta =
      const VerificationMeta('severity');
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
      'severity', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
      'local_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        type,
        category,
        description,
        shedId,
        flockId,
        severity,
        createdAt,
        updatedAt,
        syncStatus,
        localId,
        photoPath
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'logs';
  @override
  VerificationContext validateIntegrity(Insertable<Log> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('shed_id')) {
      context.handle(_shedIdMeta,
          shedId.isAcceptableOrUnknown(data['shed_id']!, _shedIdMeta));
    }
    if (data.containsKey('flock_id')) {
      context.handle(_flockIdMeta,
          flockId.isAcceptableOrUnknown(data['flock_id']!, _flockIdMeta));
    }
    if (data.containsKey('severity')) {
      context.handle(_severityMeta,
          severity.isAcceptableOrUnknown(data['severity']!, _severityMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    } else if (isInserting) {
      context.missing(_syncStatusMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Log map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Log(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      shedId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}shed_id']),
      flockId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}flock_id']),
      severity: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}severity']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_status'])!,
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_id'])!,
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
    );
  }

  @override
  $LogsTable createAlias(String alias) {
    return $LogsTable(attachedDatabase, alias);
  }
}

class Log extends DataClass implements Insertable<Log> {
  final int id;
  final String type;
  final String category;
  final String? description;
  final int? shedId;
  final int? flockId;
  final String? severity;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int syncStatus;
  final String localId;
  final String? photoPath;
  const Log(
      {required this.id,
      required this.type,
      required this.category,
      this.description,
      this.shedId,
      this.flockId,
      this.severity,
      required this.createdAt,
      required this.updatedAt,
      required this.syncStatus,
      required this.localId,
      this.photoPath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || shedId != null) {
      map['shed_id'] = Variable<int>(shedId);
    }
    if (!nullToAbsent || flockId != null) {
      map['flock_id'] = Variable<int>(flockId);
    }
    if (!nullToAbsent || severity != null) {
      map['severity'] = Variable<String>(severity);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['local_id'] = Variable<String>(localId);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    return map;
  }

  LogsCompanion toCompanion(bool nullToAbsent) {
    return LogsCompanion(
      id: Value(id),
      type: Value(type),
      category: Value(category),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      shedId:
          shedId == null && nullToAbsent ? const Value.absent() : Value(shedId),
      flockId: flockId == null && nullToAbsent
          ? const Value.absent()
          : Value(flockId),
      severity: severity == null && nullToAbsent
          ? const Value.absent()
          : Value(severity),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      localId: Value(localId),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
    );
  }

  factory Log.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Log(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      category: serializer.fromJson<String>(json['category']),
      description: serializer.fromJson<String?>(json['description']),
      shedId: serializer.fromJson<int?>(json['shedId']),
      flockId: serializer.fromJson<int?>(json['flockId']),
      severity: serializer.fromJson<String?>(json['severity']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      localId: serializer.fromJson<String>(json['localId']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'category': serializer.toJson<String>(category),
      'description': serializer.toJson<String?>(description),
      'shedId': serializer.toJson<int?>(shedId),
      'flockId': serializer.toJson<int?>(flockId),
      'severity': serializer.toJson<String?>(severity),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'localId': serializer.toJson<String>(localId),
      'photoPath': serializer.toJson<String?>(photoPath),
    };
  }

  Log copyWith(
          {int? id,
          String? type,
          String? category,
          Value<String?> description = const Value.absent(),
          Value<int?> shedId = const Value.absent(),
          Value<int?> flockId = const Value.absent(),
          Value<String?> severity = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          int? syncStatus,
          String? localId,
          Value<String?> photoPath = const Value.absent()}) =>
      Log(
        id: id ?? this.id,
        type: type ?? this.type,
        category: category ?? this.category,
        description: description.present ? description.value : this.description,
        shedId: shedId.present ? shedId.value : this.shedId,
        flockId: flockId.present ? flockId.value : this.flockId,
        severity: severity.present ? severity.value : this.severity,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        localId: localId ?? this.localId,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
      );
  @override
  String toString() {
    return (StringBuffer('Log(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('shedId: $shedId, ')
          ..write('flockId: $flockId, ')
          ..write('severity: $severity, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localId: $localId, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, category, description, shedId,
      flockId, severity, createdAt, updatedAt, syncStatus, localId, photoPath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Log &&
          other.id == this.id &&
          other.type == this.type &&
          other.category == this.category &&
          other.description == this.description &&
          other.shedId == this.shedId &&
          other.flockId == this.flockId &&
          other.severity == this.severity &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.localId == this.localId &&
          other.photoPath == this.photoPath);
}

class LogsCompanion extends UpdateCompanion<Log> {
  final Value<int> id;
  final Value<String> type;
  final Value<String> category;
  final Value<String?> description;
  final Value<int?> shedId;
  final Value<int?> flockId;
  final Value<String?> severity;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> syncStatus;
  final Value<String> localId;
  final Value<String?> photoPath;
  const LogsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.shedId = const Value.absent(),
    this.flockId = const Value.absent(),
    this.severity = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.localId = const Value.absent(),
    this.photoPath = const Value.absent(),
  });
  LogsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    required String category,
    this.description = const Value.absent(),
    this.shedId = const Value.absent(),
    this.flockId = const Value.absent(),
    this.severity = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    required int syncStatus,
    required String localId,
    this.photoPath = const Value.absent(),
  })  : type = Value(type),
        category = Value(category),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        syncStatus = Value(syncStatus),
        localId = Value(localId);
  static Insertable<Log> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? category,
    Expression<String>? description,
    Expression<int>? shedId,
    Expression<int>? flockId,
    Expression<String>? severity,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? localId,
    Expression<String>? photoPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (shedId != null) 'shed_id': shedId,
      if (flockId != null) 'flock_id': flockId,
      if (severity != null) 'severity': severity,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (localId != null) 'local_id': localId,
      if (photoPath != null) 'photo_path': photoPath,
    });
  }

  LogsCompanion copyWith(
      {Value<int>? id,
      Value<String>? type,
      Value<String>? category,
      Value<String?>? description,
      Value<int?>? shedId,
      Value<int?>? flockId,
      Value<String?>? severity,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? syncStatus,
      Value<String>? localId,
      Value<String?>? photoPath}) {
    return LogsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      category: category ?? this.category,
      description: description ?? this.description,
      shedId: shedId ?? this.shedId,
      flockId: flockId ?? this.flockId,
      severity: severity ?? this.severity,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      localId: localId ?? this.localId,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (shedId.present) {
      map['shed_id'] = Variable<int>(shedId.value);
    }
    if (flockId.present) {
      map['flock_id'] = Variable<int>(flockId.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('shedId: $shedId, ')
          ..write('flockId: $flockId, ')
          ..write('severity: $severity, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localId: $localId, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }
}

class $MovementEventsTable extends MovementEvents
    with TableInfo<$MovementEventsTable, MovementEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovementEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _shedIdMeta = const VerificationMeta('shedId');
  @override
  late final GeneratedColumn<int> shedId = GeneratedColumn<int>(
      'shed_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _flockIdMeta =
      const VerificationMeta('flockId');
  @override
  late final GeneratedColumn<int> flockId = GeneratedColumn<int>(
      'flock_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eventTypeMeta =
      const VerificationMeta('eventType');
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
      'event_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sourceShedMeta =
      const VerificationMeta('sourceShed');
  @override
  late final GeneratedColumn<String> sourceShed = GeneratedColumn<String>(
      'source_shed', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _destinationShedMeta =
      const VerificationMeta('destinationShed');
  @override
  late final GeneratedColumn<String> destinationShed = GeneratedColumn<String>(
      'destination_shed', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _eventDateMeta =
      const VerificationMeta('eventDate');
  @override
  late final GeneratedColumn<DateTime> eventDate = GeneratedColumn<DateTime>(
      'event_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
      'local_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        shedId,
        flockId,
        eventType,
        quantity,
        sourceShed,
        destinationShed,
        eventDate,
        notes,
        createdAt,
        syncStatus,
        localId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movement_events';
  @override
  VerificationContext validateIntegrity(Insertable<MovementEvent> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('shed_id')) {
      context.handle(_shedIdMeta,
          shedId.isAcceptableOrUnknown(data['shed_id']!, _shedIdMeta));
    } else if (isInserting) {
      context.missing(_shedIdMeta);
    }
    if (data.containsKey('flock_id')) {
      context.handle(_flockIdMeta,
          flockId.isAcceptableOrUnknown(data['flock_id']!, _flockIdMeta));
    } else if (isInserting) {
      context.missing(_flockIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(_eventTypeMeta,
          eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta));
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('source_shed')) {
      context.handle(
          _sourceShedMeta,
          sourceShed.isAcceptableOrUnknown(
              data['source_shed']!, _sourceShedMeta));
    }
    if (data.containsKey('destination_shed')) {
      context.handle(
          _destinationShedMeta,
          destinationShed.isAcceptableOrUnknown(
              data['destination_shed']!, _destinationShedMeta));
    }
    if (data.containsKey('event_date')) {
      context.handle(_eventDateMeta,
          eventDate.isAcceptableOrUnknown(data['event_date']!, _eventDateMeta));
    } else if (isInserting) {
      context.missing(_eventDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    } else if (isInserting) {
      context.missing(_syncStatusMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovementEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovementEvent(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      shedId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}shed_id'])!,
      flockId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}flock_id'])!,
      eventType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_type'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      sourceShed: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_shed']),
      destinationShed: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}destination_shed']),
      eventDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}event_date'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_status'])!,
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_id'])!,
    );
  }

  @override
  $MovementEventsTable createAlias(String alias) {
    return $MovementEventsTable(attachedDatabase, alias);
  }
}

class MovementEvent extends DataClass implements Insertable<MovementEvent> {
  final int id;
  final int shedId;
  final int flockId;
  final String eventType;
  final int quantity;
  final String? sourceShed;
  final String? destinationShed;
  final DateTime eventDate;
  final String? notes;
  final DateTime createdAt;
  final int syncStatus;
  final String localId;
  const MovementEvent(
      {required this.id,
      required this.shedId,
      required this.flockId,
      required this.eventType,
      required this.quantity,
      this.sourceShed,
      this.destinationShed,
      required this.eventDate,
      this.notes,
      required this.createdAt,
      required this.syncStatus,
      required this.localId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['shed_id'] = Variable<int>(shedId);
    map['flock_id'] = Variable<int>(flockId);
    map['event_type'] = Variable<String>(eventType);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || sourceShed != null) {
      map['source_shed'] = Variable<String>(sourceShed);
    }
    if (!nullToAbsent || destinationShed != null) {
      map['destination_shed'] = Variable<String>(destinationShed);
    }
    map['event_date'] = Variable<DateTime>(eventDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['local_id'] = Variable<String>(localId);
    return map;
  }

  MovementEventsCompanion toCompanion(bool nullToAbsent) {
    return MovementEventsCompanion(
      id: Value(id),
      shedId: Value(shedId),
      flockId: Value(flockId),
      eventType: Value(eventType),
      quantity: Value(quantity),
      sourceShed: sourceShed == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceShed),
      destinationShed: destinationShed == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationShed),
      eventDate: Value(eventDate),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      syncStatus: Value(syncStatus),
      localId: Value(localId),
    );
  }

  factory MovementEvent.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovementEvent(
      id: serializer.fromJson<int>(json['id']),
      shedId: serializer.fromJson<int>(json['shedId']),
      flockId: serializer.fromJson<int>(json['flockId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      quantity: serializer.fromJson<int>(json['quantity']),
      sourceShed: serializer.fromJson<String?>(json['sourceShed']),
      destinationShed: serializer.fromJson<String?>(json['destinationShed']),
      eventDate: serializer.fromJson<DateTime>(json['eventDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      localId: serializer.fromJson<String>(json['localId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'shedId': serializer.toJson<int>(shedId),
      'flockId': serializer.toJson<int>(flockId),
      'eventType': serializer.toJson<String>(eventType),
      'quantity': serializer.toJson<int>(quantity),
      'sourceShed': serializer.toJson<String?>(sourceShed),
      'destinationShed': serializer.toJson<String?>(destinationShed),
      'eventDate': serializer.toJson<DateTime>(eventDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'localId': serializer.toJson<String>(localId),
    };
  }

  MovementEvent copyWith(
          {int? id,
          int? shedId,
          int? flockId,
          String? eventType,
          int? quantity,
          Value<String?> sourceShed = const Value.absent(),
          Value<String?> destinationShed = const Value.absent(),
          DateTime? eventDate,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          int? syncStatus,
          String? localId}) =>
      MovementEvent(
        id: id ?? this.id,
        shedId: shedId ?? this.shedId,
        flockId: flockId ?? this.flockId,
        eventType: eventType ?? this.eventType,
        quantity: quantity ?? this.quantity,
        sourceShed: sourceShed.present ? sourceShed.value : this.sourceShed,
        destinationShed: destinationShed.present
            ? destinationShed.value
            : this.destinationShed,
        eventDate: eventDate ?? this.eventDate,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        syncStatus: syncStatus ?? this.syncStatus,
        localId: localId ?? this.localId,
      );
  @override
  String toString() {
    return (StringBuffer('MovementEvent(')
          ..write('id: $id, ')
          ..write('shedId: $shedId, ')
          ..write('flockId: $flockId, ')
          ..write('eventType: $eventType, ')
          ..write('quantity: $quantity, ')
          ..write('sourceShed: $sourceShed, ')
          ..write('destinationShed: $destinationShed, ')
          ..write('eventDate: $eventDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localId: $localId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      shedId,
      flockId,
      eventType,
      quantity,
      sourceShed,
      destinationShed,
      eventDate,
      notes,
      createdAt,
      syncStatus,
      localId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovementEvent &&
          other.id == this.id &&
          other.shedId == this.shedId &&
          other.flockId == this.flockId &&
          other.eventType == this.eventType &&
          other.quantity == this.quantity &&
          other.sourceShed == this.sourceShed &&
          other.destinationShed == this.destinationShed &&
          other.eventDate == this.eventDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.localId == this.localId);
}

class MovementEventsCompanion extends UpdateCompanion<MovementEvent> {
  final Value<int> id;
  final Value<int> shedId;
  final Value<int> flockId;
  final Value<String> eventType;
  final Value<int> quantity;
  final Value<String?> sourceShed;
  final Value<String?> destinationShed;
  final Value<DateTime> eventDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> syncStatus;
  final Value<String> localId;
  const MovementEventsCompanion({
    this.id = const Value.absent(),
    this.shedId = const Value.absent(),
    this.flockId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.sourceShed = const Value.absent(),
    this.destinationShed = const Value.absent(),
    this.eventDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.localId = const Value.absent(),
  });
  MovementEventsCompanion.insert({
    this.id = const Value.absent(),
    required int shedId,
    required int flockId,
    required String eventType,
    required int quantity,
    this.sourceShed = const Value.absent(),
    this.destinationShed = const Value.absent(),
    required DateTime eventDate,
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required int syncStatus,
    required String localId,
  })  : shedId = Value(shedId),
        flockId = Value(flockId),
        eventType = Value(eventType),
        quantity = Value(quantity),
        eventDate = Value(eventDate),
        createdAt = Value(createdAt),
        syncStatus = Value(syncStatus),
        localId = Value(localId);
  static Insertable<MovementEvent> custom({
    Expression<int>? id,
    Expression<int>? shedId,
    Expression<int>? flockId,
    Expression<String>? eventType,
    Expression<int>? quantity,
    Expression<String>? sourceShed,
    Expression<String>? destinationShed,
    Expression<DateTime>? eventDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? syncStatus,
    Expression<String>? localId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shedId != null) 'shed_id': shedId,
      if (flockId != null) 'flock_id': flockId,
      if (eventType != null) 'event_type': eventType,
      if (quantity != null) 'quantity': quantity,
      if (sourceShed != null) 'source_shed': sourceShed,
      if (destinationShed != null) 'destination_shed': destinationShed,
      if (eventDate != null) 'event_date': eventDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (localId != null) 'local_id': localId,
    });
  }

  MovementEventsCompanion copyWith(
      {Value<int>? id,
      Value<int>? shedId,
      Value<int>? flockId,
      Value<String>? eventType,
      Value<int>? quantity,
      Value<String?>? sourceShed,
      Value<String?>? destinationShed,
      Value<DateTime>? eventDate,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? syncStatus,
      Value<String>? localId}) {
    return MovementEventsCompanion(
      id: id ?? this.id,
      shedId: shedId ?? this.shedId,
      flockId: flockId ?? this.flockId,
      eventType: eventType ?? this.eventType,
      quantity: quantity ?? this.quantity,
      sourceShed: sourceShed ?? this.sourceShed,
      destinationShed: destinationShed ?? this.destinationShed,
      eventDate: eventDate ?? this.eventDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      localId: localId ?? this.localId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (shedId.present) {
      map['shed_id'] = Variable<int>(shedId.value);
    }
    if (flockId.present) {
      map['flock_id'] = Variable<int>(flockId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (sourceShed.present) {
      map['source_shed'] = Variable<String>(sourceShed.value);
    }
    if (destinationShed.present) {
      map['destination_shed'] = Variable<String>(destinationShed.value);
    }
    if (eventDate.present) {
      map['event_date'] = Variable<DateTime>(eventDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovementEventsCompanion(')
          ..write('id: $id, ')
          ..write('shedId: $shedId, ')
          ..write('flockId: $flockId, ')
          ..write('eventType: $eventType, ')
          ..write('quantity: $quantity, ')
          ..write('sourceShed: $sourceShed, ')
          ..write('destinationShed: $destinationShed, ')
          ..write('eventDate: $eventDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localId: $localId')
          ..write(')'))
        .toString();
  }
}

class $ShedsFlocksTable extends ShedsFlocks
    with TableInfo<$ShedsFlocksTable, ShedsFlock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShedsFlocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _shedNameMeta =
      const VerificationMeta('shedName');
  @override
  late final GeneratedColumn<String> shedName = GeneratedColumn<String>(
      'shed_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _shedCodeMeta =
      const VerificationMeta('shedCode');
  @override
  late final GeneratedColumn<String> shedCode = GeneratedColumn<String>(
      'shed_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _locationMeta =
      const VerificationMeta('location');
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
      'location', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _flockSpeciesMeta =
      const VerificationMeta('flockSpecies');
  @override
  late final GeneratedColumn<String> flockSpecies = GeneratedColumn<String>(
      'flock_species', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _initialCountMeta =
      const VerificationMeta('initialCount');
  @override
  late final GeneratedColumn<int> initialCount = GeneratedColumn<int>(
      'initial_count', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currentCountMeta =
      const VerificationMeta('currentCount');
  @override
  late final GeneratedColumn<int> currentCount = GeneratedColumn<int>(
      'current_count', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
      'local_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        shedName,
        shedCode,
        location,
        latitude,
        longitude,
        flockSpecies,
        initialCount,
        currentCount,
        createdAt,
        syncStatus,
        localId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sheds_flocks';
  @override
  VerificationContext validateIntegrity(Insertable<ShedsFlock> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('shed_name')) {
      context.handle(_shedNameMeta,
          shedName.isAcceptableOrUnknown(data['shed_name']!, _shedNameMeta));
    } else if (isInserting) {
      context.missing(_shedNameMeta);
    }
    if (data.containsKey('shed_code')) {
      context.handle(_shedCodeMeta,
          shedCode.isAcceptableOrUnknown(data['shed_code']!, _shedCodeMeta));
    } else if (isInserting) {
      context.missing(_shedCodeMeta);
    }
    if (data.containsKey('location')) {
      context.handle(_locationMeta,
          location.isAcceptableOrUnknown(data['location']!, _locationMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    if (data.containsKey('flock_species')) {
      context.handle(
          _flockSpeciesMeta,
          flockSpecies.isAcceptableOrUnknown(
              data['flock_species']!, _flockSpeciesMeta));
    }
    if (data.containsKey('initial_count')) {
      context.handle(
          _initialCountMeta,
          initialCount.isAcceptableOrUnknown(
              data['initial_count']!, _initialCountMeta));
    } else if (isInserting) {
      context.missing(_initialCountMeta);
    }
    if (data.containsKey('current_count')) {
      context.handle(
          _currentCountMeta,
          currentCount.isAcceptableOrUnknown(
              data['current_count']!, _currentCountMeta));
    } else if (isInserting) {
      context.missing(_currentCountMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    } else if (isInserting) {
      context.missing(_syncStatusMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShedsFlock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShedsFlock(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      shedName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}shed_name'])!,
      shedCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}shed_code'])!,
      location: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location']),
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
      flockSpecies: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}flock_species']),
      initialCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}initial_count'])!,
      currentCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_count'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_status'])!,
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_id'])!,
    );
  }

  @override
  $ShedsFlocksTable createAlias(String alias) {
    return $ShedsFlocksTable(attachedDatabase, alias);
  }
}

class ShedsFlock extends DataClass implements Insertable<ShedsFlock> {
  final int id;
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
  const ShedsFlock(
      {required this.id,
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
      required this.localId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['shed_name'] = Variable<String>(shedName);
    map['shed_code'] = Variable<String>(shedCode);
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || flockSpecies != null) {
      map['flock_species'] = Variable<String>(flockSpecies);
    }
    map['initial_count'] = Variable<int>(initialCount);
    map['current_count'] = Variable<int>(currentCount);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['local_id'] = Variable<String>(localId);
    return map;
  }

  ShedsFlocksCompanion toCompanion(bool nullToAbsent) {
    return ShedsFlocksCompanion(
      id: Value(id),
      shedName: Value(shedName),
      shedCode: Value(shedCode),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      flockSpecies: flockSpecies == null && nullToAbsent
          ? const Value.absent()
          : Value(flockSpecies),
      initialCount: Value(initialCount),
      currentCount: Value(currentCount),
      createdAt: Value(createdAt),
      syncStatus: Value(syncStatus),
      localId: Value(localId),
    );
  }

  factory ShedsFlock.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShedsFlock(
      id: serializer.fromJson<int>(json['id']),
      shedName: serializer.fromJson<String>(json['shedName']),
      shedCode: serializer.fromJson<String>(json['shedCode']),
      location: serializer.fromJson<String?>(json['location']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      flockSpecies: serializer.fromJson<String?>(json['flockSpecies']),
      initialCount: serializer.fromJson<int>(json['initialCount']),
      currentCount: serializer.fromJson<int>(json['currentCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      localId: serializer.fromJson<String>(json['localId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'shedName': serializer.toJson<String>(shedName),
      'shedCode': serializer.toJson<String>(shedCode),
      'location': serializer.toJson<String?>(location),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'flockSpecies': serializer.toJson<String?>(flockSpecies),
      'initialCount': serializer.toJson<int>(initialCount),
      'currentCount': serializer.toJson<int>(currentCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'localId': serializer.toJson<String>(localId),
    };
  }

  ShedsFlock copyWith(
          {int? id,
          String? shedName,
          String? shedCode,
          Value<String?> location = const Value.absent(),
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent(),
          Value<String?> flockSpecies = const Value.absent(),
          int? initialCount,
          int? currentCount,
          DateTime? createdAt,
          int? syncStatus,
          String? localId}) =>
      ShedsFlock(
        id: id ?? this.id,
        shedName: shedName ?? this.shedName,
        shedCode: shedCode ?? this.shedCode,
        location: location.present ? location.value : this.location,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
        flockSpecies:
            flockSpecies.present ? flockSpecies.value : this.flockSpecies,
        initialCount: initialCount ?? this.initialCount,
        currentCount: currentCount ?? this.currentCount,
        createdAt: createdAt ?? this.createdAt,
        syncStatus: syncStatus ?? this.syncStatus,
        localId: localId ?? this.localId,
      );
  @override
  String toString() {
    return (StringBuffer('ShedsFlock(')
          ..write('id: $id, ')
          ..write('shedName: $shedName, ')
          ..write('shedCode: $shedCode, ')
          ..write('location: $location, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('flockSpecies: $flockSpecies, ')
          ..write('initialCount: $initialCount, ')
          ..write('currentCount: $currentCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localId: $localId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      shedName,
      shedCode,
      location,
      latitude,
      longitude,
      flockSpecies,
      initialCount,
      currentCount,
      createdAt,
      syncStatus,
      localId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShedsFlock &&
          other.id == this.id &&
          other.shedName == this.shedName &&
          other.shedCode == this.shedCode &&
          other.location == this.location &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.flockSpecies == this.flockSpecies &&
          other.initialCount == this.initialCount &&
          other.currentCount == this.currentCount &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.localId == this.localId);
}

class ShedsFlocksCompanion extends UpdateCompanion<ShedsFlock> {
  final Value<int> id;
  final Value<String> shedName;
  final Value<String> shedCode;
  final Value<String?> location;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> flockSpecies;
  final Value<int> initialCount;
  final Value<int> currentCount;
  final Value<DateTime> createdAt;
  final Value<int> syncStatus;
  final Value<String> localId;
  const ShedsFlocksCompanion({
    this.id = const Value.absent(),
    this.shedName = const Value.absent(),
    this.shedCode = const Value.absent(),
    this.location = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.flockSpecies = const Value.absent(),
    this.initialCount = const Value.absent(),
    this.currentCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.localId = const Value.absent(),
  });
  ShedsFlocksCompanion.insert({
    this.id = const Value.absent(),
    required String shedName,
    required String shedCode,
    this.location = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.flockSpecies = const Value.absent(),
    required int initialCount,
    required int currentCount,
    required DateTime createdAt,
    required int syncStatus,
    required String localId,
  })  : shedName = Value(shedName),
        shedCode = Value(shedCode),
        initialCount = Value(initialCount),
        currentCount = Value(currentCount),
        createdAt = Value(createdAt),
        syncStatus = Value(syncStatus),
        localId = Value(localId);
  static Insertable<ShedsFlock> custom({
    Expression<int>? id,
    Expression<String>? shedName,
    Expression<String>? shedCode,
    Expression<String>? location,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? flockSpecies,
    Expression<int>? initialCount,
    Expression<int>? currentCount,
    Expression<DateTime>? createdAt,
    Expression<int>? syncStatus,
    Expression<String>? localId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shedName != null) 'shed_name': shedName,
      if (shedCode != null) 'shed_code': shedCode,
      if (location != null) 'location': location,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (flockSpecies != null) 'flock_species': flockSpecies,
      if (initialCount != null) 'initial_count': initialCount,
      if (currentCount != null) 'current_count': currentCount,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (localId != null) 'local_id': localId,
    });
  }

  ShedsFlocksCompanion copyWith(
      {Value<int>? id,
      Value<String>? shedName,
      Value<String>? shedCode,
      Value<String?>? location,
      Value<double?>? latitude,
      Value<double?>? longitude,
      Value<String?>? flockSpecies,
      Value<int>? initialCount,
      Value<int>? currentCount,
      Value<DateTime>? createdAt,
      Value<int>? syncStatus,
      Value<String>? localId}) {
    return ShedsFlocksCompanion(
      id: id ?? this.id,
      shedName: shedName ?? this.shedName,
      shedCode: shedCode ?? this.shedCode,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      flockSpecies: flockSpecies ?? this.flockSpecies,
      initialCount: initialCount ?? this.initialCount,
      currentCount: currentCount ?? this.currentCount,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      localId: localId ?? this.localId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (shedName.present) {
      map['shed_name'] = Variable<String>(shedName.value);
    }
    if (shedCode.present) {
      map['shed_code'] = Variable<String>(shedCode.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (flockSpecies.present) {
      map['flock_species'] = Variable<String>(flockSpecies.value);
    }
    if (initialCount.present) {
      map['initial_count'] = Variable<int>(initialCount.value);
    }
    if (currentCount.present) {
      map['current_count'] = Variable<int>(currentCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShedsFlocksCompanion(')
          ..write('id: $id, ')
          ..write('shedName: $shedName, ')
          ..write('shedCode: $shedCode, ')
          ..write('location: $location, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('flockSpecies: $flockSpecies, ')
          ..write('initialCount: $initialCount, ')
          ..write('currentCount: $currentCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localId: $localId')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _entityTableMeta =
      const VerificationMeta('entityTable');
  @override
  late final GeneratedColumn<String> entityTable = GeneratedColumn<String>(
      'entity_table', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordIdMeta =
      const VerificationMeta('recordId');
  @override
  late final GeneratedColumn<int> recordId = GeneratedColumn<int>(
      'record_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
      'priority', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _retryCountMeta =
      const VerificationMeta('retryCount');
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
      'retry_count', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        entityTable,
        recordId,
        operation,
        priority,
        payload,
        createdAt,
        retryCount,
        lastError
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_table')) {
      context.handle(
          _entityTableMeta,
          entityTable.isAcceptableOrUnknown(
              data['entity_table']!, _entityTableMeta));
    } else if (isInserting) {
      context.missing(_entityTableMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(_recordIdMeta,
          recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta));
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
          _retryCountMeta,
          retryCount.isAcceptableOrUnknown(
              data['retry_count']!, _retryCountMeta));
    } else if (isInserting) {
      context.missing(_retryCountMeta);
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      entityTable: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_table'])!,
      recordId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}record_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}priority'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      retryCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}retry_count'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final int id;
  final String entityTable;
  final int recordId;
  final String operation;
  final int priority;
  final String payload;
  final DateTime createdAt;
  final int retryCount;
  final String? lastError;
  const SyncQueueData(
      {required this.id,
      required this.entityTable,
      required this.recordId,
      required this.operation,
      required this.priority,
      required this.payload,
      required this.createdAt,
      required this.retryCount,
      this.lastError});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_table'] = Variable<String>(entityTable);
    map['record_id'] = Variable<int>(recordId);
    map['operation'] = Variable<String>(operation);
    map['priority'] = Variable<int>(priority);
    map['payload'] = Variable<String>(payload);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      entityTable: Value(entityTable),
      recordId: Value(recordId),
      operation: Value(operation),
      priority: Value(priority),
      payload: Value(payload),
      createdAt: Value(createdAt),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SyncQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      id: serializer.fromJson<int>(json['id']),
      entityTable: serializer.fromJson<String>(json['entityTable']),
      recordId: serializer.fromJson<int>(json['recordId']),
      operation: serializer.fromJson<String>(json['operation']),
      priority: serializer.fromJson<int>(json['priority']),
      payload: serializer.fromJson<String>(json['payload']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityTable': serializer.toJson<String>(entityTable),
      'recordId': serializer.toJson<int>(recordId),
      'operation': serializer.toJson<String>(operation),
      'priority': serializer.toJson<int>(priority),
      'payload': serializer.toJson<String>(payload),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SyncQueueData copyWith(
          {int? id,
          String? entityTable,
          int? recordId,
          String? operation,
          int? priority,
          String? payload,
          DateTime? createdAt,
          int? retryCount,
          Value<String?> lastError = const Value.absent()}) =>
      SyncQueueData(
        id: id ?? this.id,
        entityTable: entityTable ?? this.entityTable,
        recordId: recordId ?? this.recordId,
        operation: operation ?? this.operation,
        priority: priority ?? this.priority,
        payload: payload ?? this.payload,
        createdAt: createdAt ?? this.createdAt,
        retryCount: retryCount ?? this.retryCount,
        lastError: lastError.present ? lastError.value : this.lastError,
      );
  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('recordId: $recordId, ')
          ..write('operation: $operation, ')
          ..write('priority: $priority, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, entityTable, recordId, operation,
      priority, payload, createdAt, retryCount, lastError);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.id == this.id &&
          other.entityTable == this.entityTable &&
          other.recordId == this.recordId &&
          other.operation == this.operation &&
          other.priority == this.priority &&
          other.payload == this.payload &&
          other.createdAt == this.createdAt &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<int> id;
  final Value<String> entityTable;
  final Value<int> recordId;
  final Value<String> operation;
  final Value<int> priority;
  final Value<String> payload;
  final Value<DateTime> createdAt;
  final Value<int> retryCount;
  final Value<String?> lastError;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.entityTable = const Value.absent(),
    this.recordId = const Value.absent(),
    this.operation = const Value.absent(),
    this.priority = const Value.absent(),
    this.payload = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String entityTable,
    required int recordId,
    required String operation,
    required int priority,
    required String payload,
    required DateTime createdAt,
    required int retryCount,
    this.lastError = const Value.absent(),
  })  : entityTable = Value(entityTable),
        recordId = Value(recordId),
        operation = Value(operation),
        priority = Value(priority),
        payload = Value(payload),
        createdAt = Value(createdAt),
        retryCount = Value(retryCount);
  static Insertable<SyncQueueData> custom({
    Expression<int>? id,
    Expression<String>? entityTable,
    Expression<int>? recordId,
    Expression<String>? operation,
    Expression<int>? priority,
    Expression<String>? payload,
    Expression<DateTime>? createdAt,
    Expression<int>? retryCount,
    Expression<String>? lastError,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityTable != null) 'entity_table': entityTable,
      if (recordId != null) 'record_id': recordId,
      if (operation != null) 'operation': operation,
      if (priority != null) 'priority': priority,
      if (payload != null) 'payload': payload,
      if (createdAt != null) 'created_at': createdAt,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
    });
  }

  SyncQueueCompanion copyWith(
      {Value<int>? id,
      Value<String>? entityTable,
      Value<int>? recordId,
      Value<String>? operation,
      Value<int>? priority,
      Value<String>? payload,
      Value<DateTime>? createdAt,
      Value<int>? retryCount,
      Value<String?>? lastError}) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      entityTable: entityTable ?? this.entityTable,
      recordId: recordId ?? this.recordId,
      operation: operation ?? this.operation,
      priority: priority ?? this.priority,
      payload: payload ?? this.payload,
      createdAt: createdAt ?? this.createdAt,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityTable.present) {
      map['entity_table'] = Variable<String>(entityTable.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<int>(recordId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('recordId: $recordId, ')
          ..write('operation: $operation, ')
          ..write('priority: $priority, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  _$AppDatabaseManager get managers => _$AppDatabaseManager(this);
  late final $LogsTable logs = $LogsTable(this);
  late final $MovementEventsTable movementEvents = $MovementEventsTable(this);
  late final $ShedsFlocksTable shedsFlocks = $ShedsFlocksTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [logs, movementEvents, shedsFlocks, syncQueue];
}

typedef $$LogsTableInsertCompanionBuilder = LogsCompanion Function({
  Value<int> id,
  required String type,
  required String category,
  Value<String?> description,
  Value<int?> shedId,
  Value<int?> flockId,
  Value<String?> severity,
  required DateTime createdAt,
  required DateTime updatedAt,
  required int syncStatus,
  required String localId,
  Value<String?> photoPath,
});
typedef $$LogsTableUpdateCompanionBuilder = LogsCompanion Function({
  Value<int> id,
  Value<String> type,
  Value<String> category,
  Value<String?> description,
  Value<int?> shedId,
  Value<int?> flockId,
  Value<String?> severity,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> syncStatus,
  Value<String> localId,
  Value<String?> photoPath,
});

class $$LogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LogsTable,
    Log,
    $$LogsTableFilterComposer,
    $$LogsTableOrderingComposer,
    $$LogsTableProcessedTableManager,
    $$LogsTableInsertCompanionBuilder,
    $$LogsTableUpdateCompanionBuilder> {
  $$LogsTableTableManager(_$AppDatabase db, $LogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$LogsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$LogsTableOrderingComposer(ComposerState(db, table)),
          getChildManagerBuilder: (p) => $$LogsTableProcessedTableManager(p),
          getUpdateCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int?> shedId = const Value.absent(),
            Value<int?> flockId = const Value.absent(),
            Value<String?> severity = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> syncStatus = const Value.absent(),
            Value<String> localId = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
          }) =>
              LogsCompanion(
            id: id,
            type: type,
            category: category,
            description: description,
            shedId: shedId,
            flockId: flockId,
            severity: severity,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            localId: localId,
            photoPath: photoPath,
          ),
          getInsertCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            required String type,
            required String category,
            Value<String?> description = const Value.absent(),
            Value<int?> shedId = const Value.absent(),
            Value<int?> flockId = const Value.absent(),
            Value<String?> severity = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            required int syncStatus,
            required String localId,
            Value<String?> photoPath = const Value.absent(),
          }) =>
              LogsCompanion.insert(
            id: id,
            type: type,
            category: category,
            description: description,
            shedId: shedId,
            flockId: flockId,
            severity: severity,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            localId: localId,
            photoPath: photoPath,
          ),
        ));
}

class $$LogsTableProcessedTableManager extends ProcessedTableManager<
    _$AppDatabase,
    $LogsTable,
    Log,
    $$LogsTableFilterComposer,
    $$LogsTableOrderingComposer,
    $$LogsTableProcessedTableManager,
    $$LogsTableInsertCompanionBuilder,
    $$LogsTableUpdateCompanionBuilder> {
  $$LogsTableProcessedTableManager(super.$state);
}

class $$LogsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $LogsTable> {
  $$LogsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get type => $state.composableBuilder(
      column: $state.table.type,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get description => $state.composableBuilder(
      column: $state.table.description,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get shedId => $state.composableBuilder(
      column: $state.table.shedId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get flockId => $state.composableBuilder(
      column: $state.table.flockId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get severity => $state.composableBuilder(
      column: $state.table.severity,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get syncStatus => $state.composableBuilder(
      column: $state.table.syncStatus,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get localId => $state.composableBuilder(
      column: $state.table.localId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get photoPath => $state.composableBuilder(
      column: $state.table.photoPath,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$LogsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $LogsTable> {
  $$LogsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get type => $state.composableBuilder(
      column: $state.table.type,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get description => $state.composableBuilder(
      column: $state.table.description,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get shedId => $state.composableBuilder(
      column: $state.table.shedId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get flockId => $state.composableBuilder(
      column: $state.table.flockId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get severity => $state.composableBuilder(
      column: $state.table.severity,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get syncStatus => $state.composableBuilder(
      column: $state.table.syncStatus,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get localId => $state.composableBuilder(
      column: $state.table.localId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get photoPath => $state.composableBuilder(
      column: $state.table.photoPath,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$MovementEventsTableInsertCompanionBuilder = MovementEventsCompanion
    Function({
  Value<int> id,
  required int shedId,
  required int flockId,
  required String eventType,
  required int quantity,
  Value<String?> sourceShed,
  Value<String?> destinationShed,
  required DateTime eventDate,
  Value<String?> notes,
  required DateTime createdAt,
  required int syncStatus,
  required String localId,
});
typedef $$MovementEventsTableUpdateCompanionBuilder = MovementEventsCompanion
    Function({
  Value<int> id,
  Value<int> shedId,
  Value<int> flockId,
  Value<String> eventType,
  Value<int> quantity,
  Value<String?> sourceShed,
  Value<String?> destinationShed,
  Value<DateTime> eventDate,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> syncStatus,
  Value<String> localId,
});

class $$MovementEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovementEventsTable,
    MovementEvent,
    $$MovementEventsTableFilterComposer,
    $$MovementEventsTableOrderingComposer,
    $$MovementEventsTableProcessedTableManager,
    $$MovementEventsTableInsertCompanionBuilder,
    $$MovementEventsTableUpdateCompanionBuilder> {
  $$MovementEventsTableTableManager(
      _$AppDatabase db, $MovementEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$MovementEventsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$MovementEventsTableOrderingComposer(ComposerState(db, table)),
          getChildManagerBuilder: (p) =>
              $$MovementEventsTableProcessedTableManager(p),
          getUpdateCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            Value<int> shedId = const Value.absent(),
            Value<int> flockId = const Value.absent(),
            Value<String> eventType = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<String?> sourceShed = const Value.absent(),
            Value<String?> destinationShed = const Value.absent(),
            Value<DateTime> eventDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> syncStatus = const Value.absent(),
            Value<String> localId = const Value.absent(),
          }) =>
              MovementEventsCompanion(
            id: id,
            shedId: shedId,
            flockId: flockId,
            eventType: eventType,
            quantity: quantity,
            sourceShed: sourceShed,
            destinationShed: destinationShed,
            eventDate: eventDate,
            notes: notes,
            createdAt: createdAt,
            syncStatus: syncStatus,
            localId: localId,
          ),
          getInsertCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            required int shedId,
            required int flockId,
            required String eventType,
            required int quantity,
            Value<String?> sourceShed = const Value.absent(),
            Value<String?> destinationShed = const Value.absent(),
            required DateTime eventDate,
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            required int syncStatus,
            required String localId,
          }) =>
              MovementEventsCompanion.insert(
            id: id,
            shedId: shedId,
            flockId: flockId,
            eventType: eventType,
            quantity: quantity,
            sourceShed: sourceShed,
            destinationShed: destinationShed,
            eventDate: eventDate,
            notes: notes,
            createdAt: createdAt,
            syncStatus: syncStatus,
            localId: localId,
          ),
        ));
}

class $$MovementEventsTableProcessedTableManager extends ProcessedTableManager<
    _$AppDatabase,
    $MovementEventsTable,
    MovementEvent,
    $$MovementEventsTableFilterComposer,
    $$MovementEventsTableOrderingComposer,
    $$MovementEventsTableProcessedTableManager,
    $$MovementEventsTableInsertCompanionBuilder,
    $$MovementEventsTableUpdateCompanionBuilder> {
  $$MovementEventsTableProcessedTableManager(super.$state);
}

class $$MovementEventsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $MovementEventsTable> {
  $$MovementEventsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get shedId => $state.composableBuilder(
      column: $state.table.shedId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get flockId => $state.composableBuilder(
      column: $state.table.flockId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get eventType => $state.composableBuilder(
      column: $state.table.eventType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get quantity => $state.composableBuilder(
      column: $state.table.quantity,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get sourceShed => $state.composableBuilder(
      column: $state.table.sourceShed,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get destinationShed => $state.composableBuilder(
      column: $state.table.destinationShed,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get eventDate => $state.composableBuilder(
      column: $state.table.eventDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get syncStatus => $state.composableBuilder(
      column: $state.table.syncStatus,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get localId => $state.composableBuilder(
      column: $state.table.localId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$MovementEventsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $MovementEventsTable> {
  $$MovementEventsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get shedId => $state.composableBuilder(
      column: $state.table.shedId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get flockId => $state.composableBuilder(
      column: $state.table.flockId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get eventType => $state.composableBuilder(
      column: $state.table.eventType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get quantity => $state.composableBuilder(
      column: $state.table.quantity,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get sourceShed => $state.composableBuilder(
      column: $state.table.sourceShed,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get destinationShed => $state.composableBuilder(
      column: $state.table.destinationShed,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get eventDate => $state.composableBuilder(
      column: $state.table.eventDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get syncStatus => $state.composableBuilder(
      column: $state.table.syncStatus,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get localId => $state.composableBuilder(
      column: $state.table.localId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$ShedsFlocksTableInsertCompanionBuilder = ShedsFlocksCompanion
    Function({
  Value<int> id,
  required String shedName,
  required String shedCode,
  Value<String?> location,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> flockSpecies,
  required int initialCount,
  required int currentCount,
  required DateTime createdAt,
  required int syncStatus,
  required String localId,
});
typedef $$ShedsFlocksTableUpdateCompanionBuilder = ShedsFlocksCompanion
    Function({
  Value<int> id,
  Value<String> shedName,
  Value<String> shedCode,
  Value<String?> location,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> flockSpecies,
  Value<int> initialCount,
  Value<int> currentCount,
  Value<DateTime> createdAt,
  Value<int> syncStatus,
  Value<String> localId,
});

class $$ShedsFlocksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ShedsFlocksTable,
    ShedsFlock,
    $$ShedsFlocksTableFilterComposer,
    $$ShedsFlocksTableOrderingComposer,
    $$ShedsFlocksTableProcessedTableManager,
    $$ShedsFlocksTableInsertCompanionBuilder,
    $$ShedsFlocksTableUpdateCompanionBuilder> {
  $$ShedsFlocksTableTableManager(_$AppDatabase db, $ShedsFlocksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$ShedsFlocksTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$ShedsFlocksTableOrderingComposer(ComposerState(db, table)),
          getChildManagerBuilder: (p) =>
              $$ShedsFlocksTableProcessedTableManager(p),
          getUpdateCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            Value<String> shedName = const Value.absent(),
            Value<String> shedCode = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> flockSpecies = const Value.absent(),
            Value<int> initialCount = const Value.absent(),
            Value<int> currentCount = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> syncStatus = const Value.absent(),
            Value<String> localId = const Value.absent(),
          }) =>
              ShedsFlocksCompanion(
            id: id,
            shedName: shedName,
            shedCode: shedCode,
            location: location,
            latitude: latitude,
            longitude: longitude,
            flockSpecies: flockSpecies,
            initialCount: initialCount,
            currentCount: currentCount,
            createdAt: createdAt,
            syncStatus: syncStatus,
            localId: localId,
          ),
          getInsertCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            required String shedName,
            required String shedCode,
            Value<String?> location = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> flockSpecies = const Value.absent(),
            required int initialCount,
            required int currentCount,
            required DateTime createdAt,
            required int syncStatus,
            required String localId,
          }) =>
              ShedsFlocksCompanion.insert(
            id: id,
            shedName: shedName,
            shedCode: shedCode,
            location: location,
            latitude: latitude,
            longitude: longitude,
            flockSpecies: flockSpecies,
            initialCount: initialCount,
            currentCount: currentCount,
            createdAt: createdAt,
            syncStatus: syncStatus,
            localId: localId,
          ),
        ));
}

class $$ShedsFlocksTableProcessedTableManager extends ProcessedTableManager<
    _$AppDatabase,
    $ShedsFlocksTable,
    ShedsFlock,
    $$ShedsFlocksTableFilterComposer,
    $$ShedsFlocksTableOrderingComposer,
    $$ShedsFlocksTableProcessedTableManager,
    $$ShedsFlocksTableInsertCompanionBuilder,
    $$ShedsFlocksTableUpdateCompanionBuilder> {
  $$ShedsFlocksTableProcessedTableManager(super.$state);
}

class $$ShedsFlocksTableFilterComposer
    extends FilterComposer<_$AppDatabase, $ShedsFlocksTable> {
  $$ShedsFlocksTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get shedName => $state.composableBuilder(
      column: $state.table.shedName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get shedCode => $state.composableBuilder(
      column: $state.table.shedCode,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get location => $state.composableBuilder(
      column: $state.table.location,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get latitude => $state.composableBuilder(
      column: $state.table.latitude,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get longitude => $state.composableBuilder(
      column: $state.table.longitude,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get flockSpecies => $state.composableBuilder(
      column: $state.table.flockSpecies,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get initialCount => $state.composableBuilder(
      column: $state.table.initialCount,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get currentCount => $state.composableBuilder(
      column: $state.table.currentCount,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get syncStatus => $state.composableBuilder(
      column: $state.table.syncStatus,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get localId => $state.composableBuilder(
      column: $state.table.localId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$ShedsFlocksTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $ShedsFlocksTable> {
  $$ShedsFlocksTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get shedName => $state.composableBuilder(
      column: $state.table.shedName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get shedCode => $state.composableBuilder(
      column: $state.table.shedCode,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get location => $state.composableBuilder(
      column: $state.table.location,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get latitude => $state.composableBuilder(
      column: $state.table.latitude,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get longitude => $state.composableBuilder(
      column: $state.table.longitude,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get flockSpecies => $state.composableBuilder(
      column: $state.table.flockSpecies,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get initialCount => $state.composableBuilder(
      column: $state.table.initialCount,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get currentCount => $state.composableBuilder(
      column: $state.table.currentCount,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get syncStatus => $state.composableBuilder(
      column: $state.table.syncStatus,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get localId => $state.composableBuilder(
      column: $state.table.localId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$SyncQueueTableInsertCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  required String entityTable,
  required int recordId,
  required String operation,
  required int priority,
  required String payload,
  required DateTime createdAt,
  required int retryCount,
  Value<String?> lastError,
});
typedef $$SyncQueueTableUpdateCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  Value<String> entityTable,
  Value<int> recordId,
  Value<String> operation,
  Value<int> priority,
  Value<String> payload,
  Value<DateTime> createdAt,
  Value<int> retryCount,
  Value<String?> lastError,
});

class $$SyncQueueTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueTable,
    SyncQueueData,
    $$SyncQueueTableFilterComposer,
    $$SyncQueueTableOrderingComposer,
    $$SyncQueueTableProcessedTableManager,
    $$SyncQueueTableInsertCompanionBuilder,
    $$SyncQueueTableUpdateCompanionBuilder> {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SyncQueueTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SyncQueueTableOrderingComposer(ComposerState(db, table)),
          getChildManagerBuilder: (p) =>
              $$SyncQueueTableProcessedTableManager(p),
          getUpdateCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            Value<String> entityTable = const Value.absent(),
            Value<int> recordId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<String> payload = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
          }) =>
              SyncQueueCompanion(
            id: id,
            entityTable: entityTable,
            recordId: recordId,
            operation: operation,
            priority: priority,
            payload: payload,
            createdAt: createdAt,
            retryCount: retryCount,
            lastError: lastError,
          ),
          getInsertCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            required String entityTable,
            required int recordId,
            required String operation,
            required int priority,
            required String payload,
            required DateTime createdAt,
            required int retryCount,
            Value<String?> lastError = const Value.absent(),
          }) =>
              SyncQueueCompanion.insert(
            id: id,
            entityTable: entityTable,
            recordId: recordId,
            operation: operation,
            priority: priority,
            payload: payload,
            createdAt: createdAt,
            retryCount: retryCount,
            lastError: lastError,
          ),
        ));
}

class $$SyncQueueTableProcessedTableManager extends ProcessedTableManager<
    _$AppDatabase,
    $SyncQueueTable,
    SyncQueueData,
    $$SyncQueueTableFilterComposer,
    $$SyncQueueTableOrderingComposer,
    $$SyncQueueTableProcessedTableManager,
    $$SyncQueueTableInsertCompanionBuilder,
    $$SyncQueueTableUpdateCompanionBuilder> {
  $$SyncQueueTableProcessedTableManager(super.$state);
}

class $$SyncQueueTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get entityTable => $state.composableBuilder(
      column: $state.table.entityTable,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get recordId => $state.composableBuilder(
      column: $state.table.recordId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get operation => $state.composableBuilder(
      column: $state.table.operation,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get payload => $state.composableBuilder(
      column: $state.table.payload,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get retryCount => $state.composableBuilder(
      column: $state.table.retryCount,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$SyncQueueTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get entityTable => $state.composableBuilder(
      column: $state.table.entityTable,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get recordId => $state.composableBuilder(
      column: $state.table.recordId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get operation => $state.composableBuilder(
      column: $state.table.operation,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get payload => $state.composableBuilder(
      column: $state.table.payload,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get retryCount => $state.composableBuilder(
      column: $state.table.retryCount,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

class _$AppDatabaseManager {
  final _$AppDatabase _db;
  _$AppDatabaseManager(this._db);
  $$LogsTableTableManager get logs => $$LogsTableTableManager(_db, _db.logs);
  $$MovementEventsTableTableManager get movementEvents =>
      $$MovementEventsTableTableManager(_db, _db.movementEvents);
  $$ShedsFlocksTableTableManager get shedsFlocks =>
      $$ShedsFlocksTableTableManager(_db, _db.shedsFlocks);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
}
