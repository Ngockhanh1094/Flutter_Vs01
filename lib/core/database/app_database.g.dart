// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $StocktakingSessionsTable extends StocktakingSessions
    with TableInfo<$StocktakingSessionsTable, StocktakingSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StocktakingSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _warehouseIdMeta = const VerificationMeta(
    'warehouseId',
  );
  @override
  late final GeneratedColumn<int> warehouseId = GeneratedColumn<int>(
    'warehouse_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tangMeta = const VerificationMeta('tang');
  @override
  late final GeneratedColumn<String> tang = GeneratedColumn<String>(
    'tang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keMeta = const VerificationMeta('ke');
  @override
  late final GeneratedColumn<String> ke = GeneratedColumn<String>(
    'ke',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _submittedMeta = const VerificationMeta(
    'submitted',
  );
  @override
  late final GeneratedColumn<bool> submitted = GeneratedColumn<bool>(
    'submitted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("submitted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    warehouseId,
    tang,
    ke,
    createdAt,
    submitted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stocktaking_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StocktakingSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('warehouse_id')) {
      context.handle(
        _warehouseIdMeta,
        warehouseId.isAcceptableOrUnknown(
          data['warehouse_id']!,
          _warehouseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_warehouseIdMeta);
    }
    if (data.containsKey('tang')) {
      context.handle(
        _tangMeta,
        tang.isAcceptableOrUnknown(data['tang']!, _tangMeta),
      );
    } else if (isInserting) {
      context.missing(_tangMeta);
    }
    if (data.containsKey('ke')) {
      context.handle(_keMeta, ke.isAcceptableOrUnknown(data['ke']!, _keMeta));
    } else if (isInserting) {
      context.missing(_keMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('submitted')) {
      context.handle(
        _submittedMeta,
        submitted.isAcceptableOrUnknown(data['submitted']!, _submittedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StocktakingSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StocktakingSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      warehouseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warehouse_id'],
      )!,
      tang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tang'],
      )!,
      ke: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ke'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      submitted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}submitted'],
      )!,
    );
  }

  @override
  $StocktakingSessionsTable createAlias(String alias) {
    return $StocktakingSessionsTable(attachedDatabase, alias);
  }
}

class StocktakingSession extends DataClass
    implements Insertable<StocktakingSession> {
  final String id;
  final int warehouseId;
  final String tang;
  final String ke;
  final DateTime createdAt;
  final bool submitted;
  const StocktakingSession({
    required this.id,
    required this.warehouseId,
    required this.tang,
    required this.ke,
    required this.createdAt,
    required this.submitted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['warehouse_id'] = Variable<int>(warehouseId);
    map['tang'] = Variable<String>(tang);
    map['ke'] = Variable<String>(ke);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['submitted'] = Variable<bool>(submitted);
    return map;
  }

  StocktakingSessionsCompanion toCompanion(bool nullToAbsent) {
    return StocktakingSessionsCompanion(
      id: Value(id),
      warehouseId: Value(warehouseId),
      tang: Value(tang),
      ke: Value(ke),
      createdAt: Value(createdAt),
      submitted: Value(submitted),
    );
  }

  factory StocktakingSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StocktakingSession(
      id: serializer.fromJson<String>(json['id']),
      warehouseId: serializer.fromJson<int>(json['warehouseId']),
      tang: serializer.fromJson<String>(json['tang']),
      ke: serializer.fromJson<String>(json['ke']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      submitted: serializer.fromJson<bool>(json['submitted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'warehouseId': serializer.toJson<int>(warehouseId),
      'tang': serializer.toJson<String>(tang),
      'ke': serializer.toJson<String>(ke),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'submitted': serializer.toJson<bool>(submitted),
    };
  }

  StocktakingSession copyWith({
    String? id,
    int? warehouseId,
    String? tang,
    String? ke,
    DateTime? createdAt,
    bool? submitted,
  }) => StocktakingSession(
    id: id ?? this.id,
    warehouseId: warehouseId ?? this.warehouseId,
    tang: tang ?? this.tang,
    ke: ke ?? this.ke,
    createdAt: createdAt ?? this.createdAt,
    submitted: submitted ?? this.submitted,
  );
  StocktakingSession copyWithCompanion(StocktakingSessionsCompanion data) {
    return StocktakingSession(
      id: data.id.present ? data.id.value : this.id,
      warehouseId: data.warehouseId.present
          ? data.warehouseId.value
          : this.warehouseId,
      tang: data.tang.present ? data.tang.value : this.tang,
      ke: data.ke.present ? data.ke.value : this.ke,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      submitted: data.submitted.present ? data.submitted.value : this.submitted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StocktakingSession(')
          ..write('id: $id, ')
          ..write('warehouseId: $warehouseId, ')
          ..write('tang: $tang, ')
          ..write('ke: $ke, ')
          ..write('createdAt: $createdAt, ')
          ..write('submitted: $submitted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, warehouseId, tang, ke, createdAt, submitted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StocktakingSession &&
          other.id == this.id &&
          other.warehouseId == this.warehouseId &&
          other.tang == this.tang &&
          other.ke == this.ke &&
          other.createdAt == this.createdAt &&
          other.submitted == this.submitted);
}

class StocktakingSessionsCompanion extends UpdateCompanion<StocktakingSession> {
  final Value<String> id;
  final Value<int> warehouseId;
  final Value<String> tang;
  final Value<String> ke;
  final Value<DateTime> createdAt;
  final Value<bool> submitted;
  final Value<int> rowid;
  const StocktakingSessionsCompanion({
    this.id = const Value.absent(),
    this.warehouseId = const Value.absent(),
    this.tang = const Value.absent(),
    this.ke = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.submitted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StocktakingSessionsCompanion.insert({
    required String id,
    required int warehouseId,
    required String tang,
    required String ke,
    required DateTime createdAt,
    this.submitted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       warehouseId = Value(warehouseId),
       tang = Value(tang),
       ke = Value(ke),
       createdAt = Value(createdAt);
  static Insertable<StocktakingSession> custom({
    Expression<String>? id,
    Expression<int>? warehouseId,
    Expression<String>? tang,
    Expression<String>? ke,
    Expression<DateTime>? createdAt,
    Expression<bool>? submitted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (warehouseId != null) 'warehouse_id': warehouseId,
      if (tang != null) 'tang': tang,
      if (ke != null) 'ke': ke,
      if (createdAt != null) 'created_at': createdAt,
      if (submitted != null) 'submitted': submitted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StocktakingSessionsCompanion copyWith({
    Value<String>? id,
    Value<int>? warehouseId,
    Value<String>? tang,
    Value<String>? ke,
    Value<DateTime>? createdAt,
    Value<bool>? submitted,
    Value<int>? rowid,
  }) {
    return StocktakingSessionsCompanion(
      id: id ?? this.id,
      warehouseId: warehouseId ?? this.warehouseId,
      tang: tang ?? this.tang,
      ke: ke ?? this.ke,
      createdAt: createdAt ?? this.createdAt,
      submitted: submitted ?? this.submitted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (warehouseId.present) {
      map['warehouse_id'] = Variable<int>(warehouseId.value);
    }
    if (tang.present) {
      map['tang'] = Variable<String>(tang.value);
    }
    if (ke.present) {
      map['ke'] = Variable<String>(ke.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (submitted.present) {
      map['submitted'] = Variable<bool>(submitted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StocktakingSessionsCompanion(')
          ..write('id: $id, ')
          ..write('warehouseId: $warehouseId, ')
          ..write('tang: $tang, ')
          ..write('ke: $ke, ')
          ..write('createdAt: $createdAt, ')
          ..write('submitted: $submitted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StocktakingItemsTable extends StocktakingItems
    with TableInfo<$StocktakingItemsTable, StocktakingItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StocktakingItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maHangMeta = const VerificationMeta('maHang');
  @override
  late final GeneratedColumn<String> maHang = GeneratedColumn<String>(
    'ma_hang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenHangMeta = const VerificationMeta(
    'tenHang',
  );
  @override
  late final GeneratedColumn<String> tenHang = GeneratedColumn<String>(
    'ten_hang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soLuongMeta = const VerificationMeta(
    'soLuong',
  );
  @override
  late final GeneratedColumn<int> soLuong = GeneratedColumn<int>(
    'so_luong',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    maHang,
    tenHang,
    soLuong,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stocktaking_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<StocktakingItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('ma_hang')) {
      context.handle(
        _maHangMeta,
        maHang.isAcceptableOrUnknown(data['ma_hang']!, _maHangMeta),
      );
    } else if (isInserting) {
      context.missing(_maHangMeta);
    }
    if (data.containsKey('ten_hang')) {
      context.handle(
        _tenHangMeta,
        tenHang.isAcceptableOrUnknown(data['ten_hang']!, _tenHangMeta),
      );
    } else if (isInserting) {
      context.missing(_tenHangMeta);
    }
    if (data.containsKey('so_luong')) {
      context.handle(
        _soLuongMeta,
        soLuong.isAcceptableOrUnknown(data['so_luong']!, _soLuongMeta),
      );
    } else if (isInserting) {
      context.missing(_soLuongMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StocktakingItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StocktakingItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      maHang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ma_hang'],
      )!,
      tenHang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ten_hang'],
      )!,
      soLuong: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}so_luong'],
      )!,
    );
  }

  @override
  $StocktakingItemsTable createAlias(String alias) {
    return $StocktakingItemsTable(attachedDatabase, alias);
  }
}

class StocktakingItem extends DataClass implements Insertable<StocktakingItem> {
  final int id;
  final String sessionId;
  final String maHang;
  final String tenHang;
  final int soLuong;
  const StocktakingItem({
    required this.id,
    required this.sessionId,
    required this.maHang,
    required this.tenHang,
    required this.soLuong,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['ma_hang'] = Variable<String>(maHang);
    map['ten_hang'] = Variable<String>(tenHang);
    map['so_luong'] = Variable<int>(soLuong);
    return map;
  }

  StocktakingItemsCompanion toCompanion(bool nullToAbsent) {
    return StocktakingItemsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      maHang: Value(maHang),
      tenHang: Value(tenHang),
      soLuong: Value(soLuong),
    );
  }

  factory StocktakingItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StocktakingItem(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      maHang: serializer.fromJson<String>(json['maHang']),
      tenHang: serializer.fromJson<String>(json['tenHang']),
      soLuong: serializer.fromJson<int>(json['soLuong']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'maHang': serializer.toJson<String>(maHang),
      'tenHang': serializer.toJson<String>(tenHang),
      'soLuong': serializer.toJson<int>(soLuong),
    };
  }

  StocktakingItem copyWith({
    int? id,
    String? sessionId,
    String? maHang,
    String? tenHang,
    int? soLuong,
  }) => StocktakingItem(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    maHang: maHang ?? this.maHang,
    tenHang: tenHang ?? this.tenHang,
    soLuong: soLuong ?? this.soLuong,
  );
  StocktakingItem copyWithCompanion(StocktakingItemsCompanion data) {
    return StocktakingItem(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      maHang: data.maHang.present ? data.maHang.value : this.maHang,
      tenHang: data.tenHang.present ? data.tenHang.value : this.tenHang,
      soLuong: data.soLuong.present ? data.soLuong.value : this.soLuong,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StocktakingItem(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('maHang: $maHang, ')
          ..write('tenHang: $tenHang, ')
          ..write('soLuong: $soLuong')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sessionId, maHang, tenHang, soLuong);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StocktakingItem &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.maHang == this.maHang &&
          other.tenHang == this.tenHang &&
          other.soLuong == this.soLuong);
}

class StocktakingItemsCompanion extends UpdateCompanion<StocktakingItem> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<String> maHang;
  final Value<String> tenHang;
  final Value<int> soLuong;
  const StocktakingItemsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.maHang = const Value.absent(),
    this.tenHang = const Value.absent(),
    this.soLuong = const Value.absent(),
  });
  StocktakingItemsCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required String maHang,
    required String tenHang,
    required int soLuong,
  }) : sessionId = Value(sessionId),
       maHang = Value(maHang),
       tenHang = Value(tenHang),
       soLuong = Value(soLuong);
  static Insertable<StocktakingItem> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<String>? maHang,
    Expression<String>? tenHang,
    Expression<int>? soLuong,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (maHang != null) 'ma_hang': maHang,
      if (tenHang != null) 'ten_hang': tenHang,
      if (soLuong != null) 'so_luong': soLuong,
    });
  }

  StocktakingItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionId,
    Value<String>? maHang,
    Value<String>? tenHang,
    Value<int>? soLuong,
  }) {
    return StocktakingItemsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      maHang: maHang ?? this.maHang,
      tenHang: tenHang ?? this.tenHang,
      soLuong: soLuong ?? this.soLuong,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (maHang.present) {
      map['ma_hang'] = Variable<String>(maHang.value);
    }
    if (tenHang.present) {
      map['ten_hang'] = Variable<String>(tenHang.value);
    }
    if (soLuong.present) {
      map['so_luong'] = Variable<int>(soLuong.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StocktakingItemsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('maHang: $maHang, ')
          ..write('tenHang: $tenHang, ')
          ..write('soLuong: $soLuong')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $StocktakingSessionsTable stocktakingSessions =
      $StocktakingSessionsTable(this);
  late final $StocktakingItemsTable stocktakingItems = $StocktakingItemsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    stocktakingSessions,
    stocktakingItems,
  ];
}

typedef $$StocktakingSessionsTableCreateCompanionBuilder =
    StocktakingSessionsCompanion Function({
      required String id,
      required int warehouseId,
      required String tang,
      required String ke,
      required DateTime createdAt,
      Value<bool> submitted,
      Value<int> rowid,
    });
typedef $$StocktakingSessionsTableUpdateCompanionBuilder =
    StocktakingSessionsCompanion Function({
      Value<String> id,
      Value<int> warehouseId,
      Value<String> tang,
      Value<String> ke,
      Value<DateTime> createdAt,
      Value<bool> submitted,
      Value<int> rowid,
    });

class $$StocktakingSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $StocktakingSessionsTable> {
  $$StocktakingSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warehouseId => $composableBuilder(
    column: $table.warehouseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tang => $composableBuilder(
    column: $table.tang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ke => $composableBuilder(
    column: $table.ke,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get submitted => $composableBuilder(
    column: $table.submitted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StocktakingSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StocktakingSessionsTable> {
  $$StocktakingSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warehouseId => $composableBuilder(
    column: $table.warehouseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tang => $composableBuilder(
    column: $table.tang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ke => $composableBuilder(
    column: $table.ke,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get submitted => $composableBuilder(
    column: $table.submitted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StocktakingSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StocktakingSessionsTable> {
  $$StocktakingSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get warehouseId => $composableBuilder(
    column: $table.warehouseId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tang =>
      $composableBuilder(column: $table.tang, builder: (column) => column);

  GeneratedColumn<String> get ke =>
      $composableBuilder(column: $table.ke, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get submitted =>
      $composableBuilder(column: $table.submitted, builder: (column) => column);
}

class $$StocktakingSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StocktakingSessionsTable,
          StocktakingSession,
          $$StocktakingSessionsTableFilterComposer,
          $$StocktakingSessionsTableOrderingComposer,
          $$StocktakingSessionsTableAnnotationComposer,
          $$StocktakingSessionsTableCreateCompanionBuilder,
          $$StocktakingSessionsTableUpdateCompanionBuilder,
          (
            StocktakingSession,
            BaseReferences<
              _$AppDatabase,
              $StocktakingSessionsTable,
              StocktakingSession
            >,
          ),
          StocktakingSession,
          PrefetchHooks Function()
        > {
  $$StocktakingSessionsTableTableManager(
    _$AppDatabase db,
    $StocktakingSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StocktakingSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StocktakingSessionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StocktakingSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> warehouseId = const Value.absent(),
                Value<String> tang = const Value.absent(),
                Value<String> ke = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> submitted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StocktakingSessionsCompanion(
                id: id,
                warehouseId: warehouseId,
                tang: tang,
                ke: ke,
                createdAt: createdAt,
                submitted: submitted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int warehouseId,
                required String tang,
                required String ke,
                required DateTime createdAt,
                Value<bool> submitted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StocktakingSessionsCompanion.insert(
                id: id,
                warehouseId: warehouseId,
                tang: tang,
                ke: ke,
                createdAt: createdAt,
                submitted: submitted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StocktakingSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StocktakingSessionsTable,
      StocktakingSession,
      $$StocktakingSessionsTableFilterComposer,
      $$StocktakingSessionsTableOrderingComposer,
      $$StocktakingSessionsTableAnnotationComposer,
      $$StocktakingSessionsTableCreateCompanionBuilder,
      $$StocktakingSessionsTableUpdateCompanionBuilder,
      (
        StocktakingSession,
        BaseReferences<
          _$AppDatabase,
          $StocktakingSessionsTable,
          StocktakingSession
        >,
      ),
      StocktakingSession,
      PrefetchHooks Function()
    >;
typedef $$StocktakingItemsTableCreateCompanionBuilder =
    StocktakingItemsCompanion Function({
      Value<int> id,
      required String sessionId,
      required String maHang,
      required String tenHang,
      required int soLuong,
    });
typedef $$StocktakingItemsTableUpdateCompanionBuilder =
    StocktakingItemsCompanion Function({
      Value<int> id,
      Value<String> sessionId,
      Value<String> maHang,
      Value<String> tenHang,
      Value<int> soLuong,
    });

class $$StocktakingItemsTableFilterComposer
    extends Composer<_$AppDatabase, $StocktakingItemsTable> {
  $$StocktakingItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maHang => $composableBuilder(
    column: $table.maHang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenHang => $composableBuilder(
    column: $table.tenHang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get soLuong => $composableBuilder(
    column: $table.soLuong,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StocktakingItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $StocktakingItemsTable> {
  $$StocktakingItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maHang => $composableBuilder(
    column: $table.maHang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenHang => $composableBuilder(
    column: $table.tenHang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get soLuong => $composableBuilder(
    column: $table.soLuong,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StocktakingItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StocktakingItemsTable> {
  $$StocktakingItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get maHang =>
      $composableBuilder(column: $table.maHang, builder: (column) => column);

  GeneratedColumn<String> get tenHang =>
      $composableBuilder(column: $table.tenHang, builder: (column) => column);

  GeneratedColumn<int> get soLuong =>
      $composableBuilder(column: $table.soLuong, builder: (column) => column);
}

class $$StocktakingItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StocktakingItemsTable,
          StocktakingItem,
          $$StocktakingItemsTableFilterComposer,
          $$StocktakingItemsTableOrderingComposer,
          $$StocktakingItemsTableAnnotationComposer,
          $$StocktakingItemsTableCreateCompanionBuilder,
          $$StocktakingItemsTableUpdateCompanionBuilder,
          (
            StocktakingItem,
            BaseReferences<
              _$AppDatabase,
              $StocktakingItemsTable,
              StocktakingItem
            >,
          ),
          StocktakingItem,
          PrefetchHooks Function()
        > {
  $$StocktakingItemsTableTableManager(
    _$AppDatabase db,
    $StocktakingItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StocktakingItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StocktakingItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StocktakingItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> maHang = const Value.absent(),
                Value<String> tenHang = const Value.absent(),
                Value<int> soLuong = const Value.absent(),
              }) => StocktakingItemsCompanion(
                id: id,
                sessionId: sessionId,
                maHang: maHang,
                tenHang: tenHang,
                soLuong: soLuong,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionId,
                required String maHang,
                required String tenHang,
                required int soLuong,
              }) => StocktakingItemsCompanion.insert(
                id: id,
                sessionId: sessionId,
                maHang: maHang,
                tenHang: tenHang,
                soLuong: soLuong,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StocktakingItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StocktakingItemsTable,
      StocktakingItem,
      $$StocktakingItemsTableFilterComposer,
      $$StocktakingItemsTableOrderingComposer,
      $$StocktakingItemsTableAnnotationComposer,
      $$StocktakingItemsTableCreateCompanionBuilder,
      $$StocktakingItemsTableUpdateCompanionBuilder,
      (
        StocktakingItem,
        BaseReferences<_$AppDatabase, $StocktakingItemsTable, StocktakingItem>,
      ),
      StocktakingItem,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$StocktakingSessionsTableTableManager get stocktakingSessions =>
      $$StocktakingSessionsTableTableManager(_db, _db.stocktakingSessions);
  $$StocktakingItemsTableTableManager get stocktakingItems =>
      $$StocktakingItemsTableTableManager(_db, _db.stocktakingItems);
}
