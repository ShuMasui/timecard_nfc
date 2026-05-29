// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DetectedLogsTable extends DetectedLogs
    with TableInfo<$DetectedLogsTable, DetectedLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DetectedLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _idmMeta = const VerificationMeta('idm');
  @override
  late final GeneratedColumn<String> idm = GeneratedColumn<String>(
    'idm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, idm, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'detected_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DetectedLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('idm')) {
      context.handle(
        _idmMeta,
        idm.isAcceptableOrUnknown(data['idm']!, _idmMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DetectedLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DetectedLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idm'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DetectedLogsTable createAlias(String alias) {
    return $DetectedLogsTable(attachedDatabase, alias);
  }
}

class DetectedLog extends DataClass implements Insertable<DetectedLog> {
  final int id;

  /// 検出されたNFCのidm
  final String? idm;
  final DateTime createdAt;
  const DetectedLog({required this.id, this.idm, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idm != null) {
      map['idm'] = Variable<String>(idm);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DetectedLogsCompanion toCompanion(bool nullToAbsent) {
    return DetectedLogsCompanion(
      id: Value(id),
      idm: idm == null && nullToAbsent ? const Value.absent() : Value(idm),
      createdAt: Value(createdAt),
    );
  }

  factory DetectedLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DetectedLog(
      id: serializer.fromJson<int>(json['id']),
      idm: serializer.fromJson<String?>(json['idm']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idm': serializer.toJson<String?>(idm),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DetectedLog copyWith({
    int? id,
    Value<String?> idm = const Value.absent(),
    DateTime? createdAt,
  }) => DetectedLog(
    id: id ?? this.id,
    idm: idm.present ? idm.value : this.idm,
    createdAt: createdAt ?? this.createdAt,
  );
  DetectedLog copyWithCompanion(DetectedLogsCompanion data) {
    return DetectedLog(
      id: data.id.present ? data.id.value : this.id,
      idm: data.idm.present ? data.idm.value : this.idm,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DetectedLog(')
          ..write('id: $id, ')
          ..write('idm: $idm, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, idm, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DetectedLog &&
          other.id == this.id &&
          other.idm == this.idm &&
          other.createdAt == this.createdAt);
}

class DetectedLogsCompanion extends UpdateCompanion<DetectedLog> {
  final Value<int> id;
  final Value<String?> idm;
  final Value<DateTime> createdAt;
  const DetectedLogsCompanion({
    this.id = const Value.absent(),
    this.idm = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DetectedLogsCompanion.insert({
    this.id = const Value.absent(),
    this.idm = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<DetectedLog> custom({
    Expression<int>? id,
    Expression<String>? idm,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idm != null) 'idm': idm,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DetectedLogsCompanion copyWith({
    Value<int>? id,
    Value<String?>? idm,
    Value<DateTime>? createdAt,
  }) {
    return DetectedLogsCompanion(
      id: id ?? this.id,
      idm: idm ?? this.idm,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idm.present) {
      map['idm'] = Variable<String>(idm.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DetectedLogsCompanion(')
          ..write('id: $id, ')
          ..write('idm: $idm, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $NfcTagsTable extends NfcTags with TableInfo<$NfcTagsTable, NfcTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NfcTagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _idmMeta = const VerificationMeta('idm');
  @override
  late final GeneratedColumn<String> idm = GeneratedColumn<String>(
    'idm',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, idm, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nfc_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<NfcTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('idm')) {
      context.handle(
        _idmMeta,
        idm.isAcceptableOrUnknown(data['idm']!, _idmMeta),
      );
    } else if (isInserting) {
      context.missing(_idmMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NfcTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NfcTag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idm'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $NfcTagsTable createAlias(String alias) {
    return $NfcTagsTable(attachedDatabase, alias);
  }
}

class NfcTag extends DataClass implements Insertable<NfcTag> {
  final int id;
  final String idm;
  final DateTime addedAt;
  const NfcTag({required this.id, required this.idm, required this.addedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['idm'] = Variable<String>(idm);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  NfcTagsCompanion toCompanion(bool nullToAbsent) {
    return NfcTagsCompanion(
      id: Value(id),
      idm: Value(idm),
      addedAt: Value(addedAt),
    );
  }

  factory NfcTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NfcTag(
      id: serializer.fromJson<int>(json['id']),
      idm: serializer.fromJson<String>(json['idm']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idm': serializer.toJson<String>(idm),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  NfcTag copyWith({int? id, String? idm, DateTime? addedAt}) => NfcTag(
    id: id ?? this.id,
    idm: idm ?? this.idm,
    addedAt: addedAt ?? this.addedAt,
  );
  NfcTag copyWithCompanion(NfcTagsCompanion data) {
    return NfcTag(
      id: data.id.present ? data.id.value : this.id,
      idm: data.idm.present ? data.idm.value : this.idm,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NfcTag(')
          ..write('id: $id, ')
          ..write('idm: $idm, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, idm, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NfcTag &&
          other.id == this.id &&
          other.idm == this.idm &&
          other.addedAt == this.addedAt);
}

class NfcTagsCompanion extends UpdateCompanion<NfcTag> {
  final Value<int> id;
  final Value<String> idm;
  final Value<DateTime> addedAt;
  const NfcTagsCompanion({
    this.id = const Value.absent(),
    this.idm = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  NfcTagsCompanion.insert({
    this.id = const Value.absent(),
    required String idm,
    this.addedAt = const Value.absent(),
  }) : idm = Value(idm);
  static Insertable<NfcTag> custom({
    Expression<int>? id,
    Expression<String>? idm,
    Expression<DateTime>? addedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idm != null) 'idm': idm,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  NfcTagsCompanion copyWith({
    Value<int>? id,
    Value<String>? idm,
    Value<DateTime>? addedAt,
  }) {
    return NfcTagsCompanion(
      id: id ?? this.id,
      idm: idm ?? this.idm,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idm.present) {
      map['idm'] = Variable<String>(idm.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NfcTagsCompanion(')
          ..write('id: $id, ')
          ..write('idm: $idm, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

class $MajorClassesTable extends MajorClasses
    with TableInfo<$MajorClassesTable, MajorClassesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MajorClassesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _isDeletableMeta = const VerificationMeta(
    'isDeletable',
  );
  @override
  late final GeneratedColumn<bool> isDeletable = GeneratedColumn<bool>(
    'is_deletable',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deletable" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt, isDeletable];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'major_classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<MajorClassesData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('is_deletable')) {
      context.handle(
        _isDeletableMeta,
        isDeletable.isAcceptableOrUnknown(
          data['is_deletable']!,
          _isDeletableMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MajorClassesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MajorClassesData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      isDeletable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deletable'],
      )!,
    );
  }

  @override
  $MajorClassesTable createAlias(String alias) {
    return $MajorClassesTable(attachedDatabase, alias);
  }
}

class MajorClassesData extends DataClass
    implements Insertable<MajorClassesData> {
  final int id;

  /// 大分類の名称
  final String name;
  final DateTime createdAt;

  /// 消して良いエントリかの宣言
  final bool isDeletable;
  const MajorClassesData({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.isDeletable,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['is_deletable'] = Variable<bool>(isDeletable);
    return map;
  }

  MajorClassesCompanion toCompanion(bool nullToAbsent) {
    return MajorClassesCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
      isDeletable: Value(isDeletable),
    );
  }

  factory MajorClassesData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MajorClassesData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      isDeletable: serializer.fromJson<bool>(json['isDeletable']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'isDeletable': serializer.toJson<bool>(isDeletable),
    };
  }

  MajorClassesData copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
    bool? isDeletable,
  }) => MajorClassesData(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
    isDeletable: isDeletable ?? this.isDeletable,
  );
  MajorClassesData copyWithCompanion(MajorClassesCompanion data) {
    return MajorClassesData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isDeletable: data.isDeletable.present
          ? data.isDeletable.value
          : this.isDeletable,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MajorClassesData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('isDeletable: $isDeletable')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt, isDeletable);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MajorClassesData &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt &&
          other.isDeletable == this.isDeletable);
}

class MajorClassesCompanion extends UpdateCompanion<MajorClassesData> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  final Value<bool> isDeletable;
  const MajorClassesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isDeletable = const Value.absent(),
  });
  MajorClassesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.createdAt = const Value.absent(),
    this.isDeletable = const Value.absent(),
  }) : name = Value(name);
  static Insertable<MajorClassesData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<bool>? isDeletable,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (isDeletable != null) 'is_deletable': isDeletable,
    });
  }

  MajorClassesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
    Value<bool>? isDeletable,
  }) {
    return MajorClassesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      isDeletable: isDeletable ?? this.isDeletable,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (isDeletable.present) {
      map['is_deletable'] = Variable<bool>(isDeletable.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MajorClassesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('isDeletable: $isDeletable')
          ..write(')'))
        .toString();
  }
}

class $MinorClassesTable extends MinorClasses
    with TableInfo<$MinorClassesTable, MinorClassesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MinorClassesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _majorClassIdMeta = const VerificationMeta(
    'majorClassId',
  );
  @override
  late final GeneratedColumn<int> majorClassId = GeneratedColumn<int>(
    'major_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES major_classes (id)',
    ),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _isDeletableMeta = const VerificationMeta(
    'isDeletable',
  );
  @override
  late final GeneratedColumn<bool> isDeletable = GeneratedColumn<bool>(
    'is_deletable',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deletable" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    majorClassId,
    createdAt,
    isDeletable,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'minor_classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<MinorClassesData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('major_class_id')) {
      context.handle(
        _majorClassIdMeta,
        majorClassId.isAcceptableOrUnknown(
          data['major_class_id']!,
          _majorClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_majorClassIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('is_deletable')) {
      context.handle(
        _isDeletableMeta,
        isDeletable.isAcceptableOrUnknown(
          data['is_deletable']!,
          _isDeletableMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MinorClassesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MinorClassesData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      majorClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}major_class_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      isDeletable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deletable'],
      )!,
    );
  }

  @override
  $MinorClassesTable createAlias(String alias) {
    return $MinorClassesTable(attachedDatabase, alias);
  }
}

class MinorClassesData extends DataClass
    implements Insertable<MinorClassesData> {
  final int id;
  final String name;
  final int majorClassId;
  final DateTime createdAt;
  final bool isDeletable;
  const MinorClassesData({
    required this.id,
    required this.name,
    required this.majorClassId,
    required this.createdAt,
    required this.isDeletable,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['major_class_id'] = Variable<int>(majorClassId);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['is_deletable'] = Variable<bool>(isDeletable);
    return map;
  }

  MinorClassesCompanion toCompanion(bool nullToAbsent) {
    return MinorClassesCompanion(
      id: Value(id),
      name: Value(name),
      majorClassId: Value(majorClassId),
      createdAt: Value(createdAt),
      isDeletable: Value(isDeletable),
    );
  }

  factory MinorClassesData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MinorClassesData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      majorClassId: serializer.fromJson<int>(json['majorClassId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      isDeletable: serializer.fromJson<bool>(json['isDeletable']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'majorClassId': serializer.toJson<int>(majorClassId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'isDeletable': serializer.toJson<bool>(isDeletable),
    };
  }

  MinorClassesData copyWith({
    int? id,
    String? name,
    int? majorClassId,
    DateTime? createdAt,
    bool? isDeletable,
  }) => MinorClassesData(
    id: id ?? this.id,
    name: name ?? this.name,
    majorClassId: majorClassId ?? this.majorClassId,
    createdAt: createdAt ?? this.createdAt,
    isDeletable: isDeletable ?? this.isDeletable,
  );
  MinorClassesData copyWithCompanion(MinorClassesCompanion data) {
    return MinorClassesData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      majorClassId: data.majorClassId.present
          ? data.majorClassId.value
          : this.majorClassId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isDeletable: data.isDeletable.present
          ? data.isDeletable.value
          : this.isDeletable,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MinorClassesData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('majorClassId: $majorClassId, ')
          ..write('createdAt: $createdAt, ')
          ..write('isDeletable: $isDeletable')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, majorClassId, createdAt, isDeletable);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MinorClassesData &&
          other.id == this.id &&
          other.name == this.name &&
          other.majorClassId == this.majorClassId &&
          other.createdAt == this.createdAt &&
          other.isDeletable == this.isDeletable);
}

class MinorClassesCompanion extends UpdateCompanion<MinorClassesData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> majorClassId;
  final Value<DateTime> createdAt;
  final Value<bool> isDeletable;
  const MinorClassesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.majorClassId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isDeletable = const Value.absent(),
  });
  MinorClassesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int majorClassId,
    this.createdAt = const Value.absent(),
    this.isDeletable = const Value.absent(),
  }) : name = Value(name),
       majorClassId = Value(majorClassId);
  static Insertable<MinorClassesData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? majorClassId,
    Expression<DateTime>? createdAt,
    Expression<bool>? isDeletable,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (majorClassId != null) 'major_class_id': majorClassId,
      if (createdAt != null) 'created_at': createdAt,
      if (isDeletable != null) 'is_deletable': isDeletable,
    });
  }

  MinorClassesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? majorClassId,
    Value<DateTime>? createdAt,
    Value<bool>? isDeletable,
  }) {
    return MinorClassesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      majorClassId: majorClassId ?? this.majorClassId,
      createdAt: createdAt ?? this.createdAt,
      isDeletable: isDeletable ?? this.isDeletable,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (majorClassId.present) {
      map['major_class_id'] = Variable<int>(majorClassId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (isDeletable.present) {
      map['is_deletable'] = Variable<bool>(isDeletable.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MinorClassesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('majorClassId: $majorClassId, ')
          ..write('createdAt: $createdAt, ')
          ..write('isDeletable: $isDeletable')
          ..write(')'))
        .toString();
  }
}

class $TasksTable extends Tasks with TableInfo<$TasksTable, Task> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nfcTagIdMeta = const VerificationMeta(
    'nfcTagId',
  );
  @override
  late final GeneratedColumn<int> nfcTagId = GeneratedColumn<int>(
    'nfc_tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES nfc_tags (id)',
    ),
  );
  static const VerificationMeta _minorClassIdMeta = const VerificationMeta(
    'minorClassId',
  );
  @override
  late final GeneratedColumn<int> minorClassId = GeneratedColumn<int>(
    'minor_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES minor_classes (id)',
    ),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    nfcTagId,
    minorClassId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Task> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('nfc_tag_id')) {
      context.handle(
        _nfcTagIdMeta,
        nfcTagId.isAcceptableOrUnknown(data['nfc_tag_id']!, _nfcTagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_nfcTagIdMeta);
    }
    if (data.containsKey('minor_class_id')) {
      context.handle(
        _minorClassIdMeta,
        minorClassId.isAcceptableOrUnknown(
          data['minor_class_id']!,
          _minorClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minorClassIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Task map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Task(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nfcTagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nfc_tag_id'],
      )!,
      minorClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minor_class_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }
}

class Task extends DataClass implements Insertable<Task> {
  final int id;
  final String name;

  /// nfc_tags の id への外部参照
  final int nfcTagId;

  /// minor_classes の id への外部参照
  final int minorClassId;
  final DateTime createdAt;
  const Task({
    required this.id,
    required this.name,
    required this.nfcTagId,
    required this.minorClassId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['nfc_tag_id'] = Variable<int>(nfcTagId);
    map['minor_class_id'] = Variable<int>(minorClassId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      name: Value(name),
      nfcTagId: Value(nfcTagId),
      minorClassId: Value(minorClassId),
      createdAt: Value(createdAt),
    );
  }

  factory Task.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Task(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      nfcTagId: serializer.fromJson<int>(json['nfcTagId']),
      minorClassId: serializer.fromJson<int>(json['minorClassId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'nfcTagId': serializer.toJson<int>(nfcTagId),
      'minorClassId': serializer.toJson<int>(minorClassId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Task copyWith({
    int? id,
    String? name,
    int? nfcTagId,
    int? minorClassId,
    DateTime? createdAt,
  }) => Task(
    id: id ?? this.id,
    name: name ?? this.name,
    nfcTagId: nfcTagId ?? this.nfcTagId,
    minorClassId: minorClassId ?? this.minorClassId,
    createdAt: createdAt ?? this.createdAt,
  );
  Task copyWithCompanion(TasksCompanion data) {
    return Task(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      nfcTagId: data.nfcTagId.present ? data.nfcTagId.value : this.nfcTagId,
      minorClassId: data.minorClassId.present
          ? data.minorClassId.value
          : this.minorClassId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Task(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nfcTagId: $nfcTagId, ')
          ..write('minorClassId: $minorClassId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, nfcTagId, minorClassId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Task &&
          other.id == this.id &&
          other.name == this.name &&
          other.nfcTagId == this.nfcTagId &&
          other.minorClassId == this.minorClassId &&
          other.createdAt == this.createdAt);
}

class TasksCompanion extends UpdateCompanion<Task> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> nfcTagId;
  final Value<int> minorClassId;
  final Value<DateTime> createdAt;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.nfcTagId = const Value.absent(),
    this.minorClassId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TasksCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int nfcTagId,
    required int minorClassId,
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       nfcTagId = Value(nfcTagId),
       minorClassId = Value(minorClassId);
  static Insertable<Task> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? nfcTagId,
    Expression<int>? minorClassId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (nfcTagId != null) 'nfc_tag_id': nfcTagId,
      if (minorClassId != null) 'minor_class_id': minorClassId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TasksCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? nfcTagId,
    Value<int>? minorClassId,
    Value<DateTime>? createdAt,
  }) {
    return TasksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      nfcTagId: nfcTagId ?? this.nfcTagId,
      minorClassId: minorClassId ?? this.minorClassId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nfcTagId.present) {
      map['nfc_tag_id'] = Variable<int>(nfcTagId.value);
    }
    if (minorClassId.present) {
      map['minor_class_id'] = Variable<int>(minorClassId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nfcTagId: $nfcTagId, ')
          ..write('minorClassId: $minorClassId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TaskLogsTable extends TaskLogs with TableInfo<$TaskLogsTable, TaskLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tasks (id)',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, taskId, startedAt, endedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}task_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
    );
  }

  @override
  $TaskLogsTable createAlias(String alias) {
    return $TaskLogsTable(attachedDatabase, alias);
  }
}

class TaskLog extends DataClass implements Insertable<TaskLog> {
  final int id;

  /// tasks テーブルの id を参照する外部キー（int型）
  final int taskId;

  /// 開始時刻
  final DateTime startedAt;

  /// 終了時刻（nullであればアクティブ）
  final DateTime? endedAt;
  const TaskLog({
    required this.id,
    required this.taskId,
    required this.startedAt,
    this.endedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['task_id'] = Variable<int>(taskId);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    return map;
  }

  TaskLogsCompanion toCompanion(bool nullToAbsent) {
    return TaskLogsCompanion(
      id: Value(id),
      taskId: Value(taskId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
    );
  }

  factory TaskLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskLog(
      id: serializer.fromJson<int>(json['id']),
      taskId: serializer.fromJson<int>(json['taskId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'taskId': serializer.toJson<int>(taskId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
    };
  }

  TaskLog copyWith({
    int? id,
    int? taskId,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
  }) => TaskLog(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
  );
  TaskLog copyWithCompanion(TaskLogsCompanion data) {
    return TaskLog(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskLog(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, taskId, startedAt, endedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskLog &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt);
}

class TaskLogsCompanion extends UpdateCompanion<TaskLog> {
  final Value<int> id;
  final Value<int> taskId;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  const TaskLogsCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
  });
  TaskLogsCompanion.insert({
    this.id = const Value.absent(),
    required int taskId,
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
  }) : taskId = Value(taskId);
  static Insertable<TaskLog> custom({
    Expression<int>? id,
    Expression<int>? taskId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
    });
  }

  TaskLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? taskId,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
  }) {
    return TaskLogsCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskLogsCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DetectedLogsTable detectedLogs = $DetectedLogsTable(this);
  late final $NfcTagsTable nfcTags = $NfcTagsTable(this);
  late final $MajorClassesTable majorClasses = $MajorClassesTable(this);
  late final $MinorClassesTable minorClasses = $MinorClassesTable(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $TaskLogsTable taskLogs = $TaskLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    detectedLogs,
    nfcTags,
    majorClasses,
    minorClasses,
    tasks,
    taskLogs,
  ];
}

typedef $$DetectedLogsTableCreateCompanionBuilder =
    DetectedLogsCompanion Function({
      Value<int> id,
      Value<String?> idm,
      Value<DateTime> createdAt,
    });
typedef $$DetectedLogsTableUpdateCompanionBuilder =
    DetectedLogsCompanion Function({
      Value<int> id,
      Value<String?> idm,
      Value<DateTime> createdAt,
    });

class $$DetectedLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DetectedLogsTable> {
  $$DetectedLogsTableFilterComposer({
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

  ColumnFilters<String> get idm => $composableBuilder(
    column: $table.idm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DetectedLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DetectedLogsTable> {
  $$DetectedLogsTableOrderingComposer({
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

  ColumnOrderings<String> get idm => $composableBuilder(
    column: $table.idm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DetectedLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DetectedLogsTable> {
  $$DetectedLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idm =>
      $composableBuilder(column: $table.idm, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DetectedLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DetectedLogsTable,
          DetectedLog,
          $$DetectedLogsTableFilterComposer,
          $$DetectedLogsTableOrderingComposer,
          $$DetectedLogsTableAnnotationComposer,
          $$DetectedLogsTableCreateCompanionBuilder,
          $$DetectedLogsTableUpdateCompanionBuilder,
          (
            DetectedLog,
            BaseReferences<_$AppDatabase, $DetectedLogsTable, DetectedLog>,
          ),
          DetectedLog,
          PrefetchHooks Function()
        > {
  $$DetectedLogsTableTableManager(_$AppDatabase db, $DetectedLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DetectedLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DetectedLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DetectedLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idm = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) =>
                  DetectedLogsCompanion(id: id, idm: idm, createdAt: createdAt),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idm = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DetectedLogsCompanion.insert(
                id: id,
                idm: idm,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DetectedLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DetectedLogsTable,
      DetectedLog,
      $$DetectedLogsTableFilterComposer,
      $$DetectedLogsTableOrderingComposer,
      $$DetectedLogsTableAnnotationComposer,
      $$DetectedLogsTableCreateCompanionBuilder,
      $$DetectedLogsTableUpdateCompanionBuilder,
      (
        DetectedLog,
        BaseReferences<_$AppDatabase, $DetectedLogsTable, DetectedLog>,
      ),
      DetectedLog,
      PrefetchHooks Function()
    >;
typedef $$NfcTagsTableCreateCompanionBuilder =
    NfcTagsCompanion Function({
      Value<int> id,
      required String idm,
      Value<DateTime> addedAt,
    });
typedef $$NfcTagsTableUpdateCompanionBuilder =
    NfcTagsCompanion Function({
      Value<int> id,
      Value<String> idm,
      Value<DateTime> addedAt,
    });

final class $$NfcTagsTableReferences
    extends BaseReferences<_$AppDatabase, $NfcTagsTable, NfcTag> {
  $$NfcTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TasksTable, List<Task>> _tasksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tasks,
    aliasName: $_aliasNameGenerator(db.nfcTags.id, db.tasks.nfcTagId),
  );

  $$TasksTableProcessedTableManager get tasksRefs {
    final manager = $$TasksTableTableManager(
      $_db,
      $_db.tasks,
    ).filter((f) => f.nfcTagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tasksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NfcTagsTableFilterComposer
    extends Composer<_$AppDatabase, $NfcTagsTable> {
  $$NfcTagsTableFilterComposer({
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

  ColumnFilters<String> get idm => $composableBuilder(
    column: $table.idm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> tasksRefs(
    Expression<bool> Function($$TasksTableFilterComposer f) f,
  ) {
    final $$TasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.nfcTagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableFilterComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NfcTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $NfcTagsTable> {
  $$NfcTagsTableOrderingComposer({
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

  ColumnOrderings<String> get idm => $composableBuilder(
    column: $table.idm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NfcTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NfcTagsTable> {
  $$NfcTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idm =>
      $composableBuilder(column: $table.idm, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  Expression<T> tasksRefs<T extends Object>(
    Expression<T> Function($$TasksTableAnnotationComposer a) f,
  ) {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.nfcTagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableAnnotationComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NfcTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NfcTagsTable,
          NfcTag,
          $$NfcTagsTableFilterComposer,
          $$NfcTagsTableOrderingComposer,
          $$NfcTagsTableAnnotationComposer,
          $$NfcTagsTableCreateCompanionBuilder,
          $$NfcTagsTableUpdateCompanionBuilder,
          (NfcTag, $$NfcTagsTableReferences),
          NfcTag,
          PrefetchHooks Function({bool tasksRefs})
        > {
  $$NfcTagsTableTableManager(_$AppDatabase db, $NfcTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NfcTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NfcTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NfcTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> idm = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => NfcTagsCompanion(id: id, idm: idm, addedAt: addedAt),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String idm,
                Value<DateTime> addedAt = const Value.absent(),
              }) => NfcTagsCompanion.insert(id: id, idm: idm, addedAt: addedAt),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$NfcTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tasksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (tasksRefs) db.tasks],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (tasksRefs)
                    await $_getPrefetchedData<NfcTag, $NfcTagsTable, Task>(
                      currentTable: table,
                      referencedTable: $$NfcTagsTableReferences._tasksRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$NfcTagsTableReferences(db, table, p0).tasksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.nfcTagId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$NfcTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NfcTagsTable,
      NfcTag,
      $$NfcTagsTableFilterComposer,
      $$NfcTagsTableOrderingComposer,
      $$NfcTagsTableAnnotationComposer,
      $$NfcTagsTableCreateCompanionBuilder,
      $$NfcTagsTableUpdateCompanionBuilder,
      (NfcTag, $$NfcTagsTableReferences),
      NfcTag,
      PrefetchHooks Function({bool tasksRefs})
    >;
typedef $$MajorClassesTableCreateCompanionBuilder =
    MajorClassesCompanion Function({
      Value<int> id,
      required String name,
      Value<DateTime> createdAt,
      Value<bool> isDeletable,
    });
typedef $$MajorClassesTableUpdateCompanionBuilder =
    MajorClassesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> createdAt,
      Value<bool> isDeletable,
    });

final class $$MajorClassesTableReferences
    extends
        BaseReferences<_$AppDatabase, $MajorClassesTable, MajorClassesData> {
  $$MajorClassesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MinorClassesTable, List<MinorClassesData>>
  _minorClassesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.minorClasses,
    aliasName: $_aliasNameGenerator(
      db.majorClasses.id,
      db.minorClasses.majorClassId,
    ),
  );

  $$MinorClassesTableProcessedTableManager get minorClassesRefs {
    final manager = $$MinorClassesTableTableManager(
      $_db,
      $_db.minorClasses,
    ).filter((f) => f.majorClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_minorClassesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MajorClassesTableFilterComposer
    extends Composer<_$AppDatabase, $MajorClassesTable> {
  $$MajorClassesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeletable => $composableBuilder(
    column: $table.isDeletable,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> minorClassesRefs(
    Expression<bool> Function($$MinorClassesTableFilterComposer f) f,
  ) {
    final $$MinorClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.minorClasses,
      getReferencedColumn: (t) => t.majorClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MinorClassesTableFilterComposer(
            $db: $db,
            $table: $db.minorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MajorClassesTableOrderingComposer
    extends Composer<_$AppDatabase, $MajorClassesTable> {
  $$MajorClassesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeletable => $composableBuilder(
    column: $table.isDeletable,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MajorClassesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MajorClassesTable> {
  $$MajorClassesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeletable => $composableBuilder(
    column: $table.isDeletable,
    builder: (column) => column,
  );

  Expression<T> minorClassesRefs<T extends Object>(
    Expression<T> Function($$MinorClassesTableAnnotationComposer a) f,
  ) {
    final $$MinorClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.minorClasses,
      getReferencedColumn: (t) => t.majorClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MinorClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.minorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MajorClassesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MajorClassesTable,
          MajorClassesData,
          $$MajorClassesTableFilterComposer,
          $$MajorClassesTableOrderingComposer,
          $$MajorClassesTableAnnotationComposer,
          $$MajorClassesTableCreateCompanionBuilder,
          $$MajorClassesTableUpdateCompanionBuilder,
          (MajorClassesData, $$MajorClassesTableReferences),
          MajorClassesData,
          PrefetchHooks Function({bool minorClassesRefs})
        > {
  $$MajorClassesTableTableManager(_$AppDatabase db, $MajorClassesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MajorClassesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MajorClassesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MajorClassesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> isDeletable = const Value.absent(),
              }) => MajorClassesCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
                isDeletable: isDeletable,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> isDeletable = const Value.absent(),
              }) => MajorClassesCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
                isDeletable: isDeletable,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MajorClassesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({minorClassesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (minorClassesRefs) db.minorClasses],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (minorClassesRefs)
                    await $_getPrefetchedData<
                      MajorClassesData,
                      $MajorClassesTable,
                      MinorClassesData
                    >(
                      currentTable: table,
                      referencedTable: $$MajorClassesTableReferences
                          ._minorClassesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MajorClassesTableReferences(
                            db,
                            table,
                            p0,
                          ).minorClassesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.majorClassId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MajorClassesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MajorClassesTable,
      MajorClassesData,
      $$MajorClassesTableFilterComposer,
      $$MajorClassesTableOrderingComposer,
      $$MajorClassesTableAnnotationComposer,
      $$MajorClassesTableCreateCompanionBuilder,
      $$MajorClassesTableUpdateCompanionBuilder,
      (MajorClassesData, $$MajorClassesTableReferences),
      MajorClassesData,
      PrefetchHooks Function({bool minorClassesRefs})
    >;
typedef $$MinorClassesTableCreateCompanionBuilder =
    MinorClassesCompanion Function({
      Value<int> id,
      required String name,
      required int majorClassId,
      Value<DateTime> createdAt,
      Value<bool> isDeletable,
    });
typedef $$MinorClassesTableUpdateCompanionBuilder =
    MinorClassesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> majorClassId,
      Value<DateTime> createdAt,
      Value<bool> isDeletable,
    });

final class $$MinorClassesTableReferences
    extends
        BaseReferences<_$AppDatabase, $MinorClassesTable, MinorClassesData> {
  $$MinorClassesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MajorClassesTable _majorClassIdTable(_$AppDatabase db) =>
      db.majorClasses.createAlias(
        $_aliasNameGenerator(db.minorClasses.majorClassId, db.majorClasses.id),
      );

  $$MajorClassesTableProcessedTableManager get majorClassId {
    final $_column = $_itemColumn<int>('major_class_id')!;

    final manager = $$MajorClassesTableTableManager(
      $_db,
      $_db.majorClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_majorClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TasksTable, List<Task>> _tasksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tasks,
    aliasName: $_aliasNameGenerator(db.minorClasses.id, db.tasks.minorClassId),
  );

  $$TasksTableProcessedTableManager get tasksRefs {
    final manager = $$TasksTableTableManager(
      $_db,
      $_db.tasks,
    ).filter((f) => f.minorClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tasksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MinorClassesTableFilterComposer
    extends Composer<_$AppDatabase, $MinorClassesTable> {
  $$MinorClassesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeletable => $composableBuilder(
    column: $table.isDeletable,
    builder: (column) => ColumnFilters(column),
  );

  $$MajorClassesTableFilterComposer get majorClassId {
    final $$MajorClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.majorClassId,
      referencedTable: $db.majorClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MajorClassesTableFilterComposer(
            $db: $db,
            $table: $db.majorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> tasksRefs(
    Expression<bool> Function($$TasksTableFilterComposer f) f,
  ) {
    final $$TasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.minorClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableFilterComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MinorClassesTableOrderingComposer
    extends Composer<_$AppDatabase, $MinorClassesTable> {
  $$MinorClassesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeletable => $composableBuilder(
    column: $table.isDeletable,
    builder: (column) => ColumnOrderings(column),
  );

  $$MajorClassesTableOrderingComposer get majorClassId {
    final $$MajorClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.majorClassId,
      referencedTable: $db.majorClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MajorClassesTableOrderingComposer(
            $db: $db,
            $table: $db.majorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MinorClassesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MinorClassesTable> {
  $$MinorClassesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeletable => $composableBuilder(
    column: $table.isDeletable,
    builder: (column) => column,
  );

  $$MajorClassesTableAnnotationComposer get majorClassId {
    final $$MajorClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.majorClassId,
      referencedTable: $db.majorClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MajorClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.majorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> tasksRefs<T extends Object>(
    Expression<T> Function($$TasksTableAnnotationComposer a) f,
  ) {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.minorClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableAnnotationComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MinorClassesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MinorClassesTable,
          MinorClassesData,
          $$MinorClassesTableFilterComposer,
          $$MinorClassesTableOrderingComposer,
          $$MinorClassesTableAnnotationComposer,
          $$MinorClassesTableCreateCompanionBuilder,
          $$MinorClassesTableUpdateCompanionBuilder,
          (MinorClassesData, $$MinorClassesTableReferences),
          MinorClassesData,
          PrefetchHooks Function({bool majorClassId, bool tasksRefs})
        > {
  $$MinorClassesTableTableManager(_$AppDatabase db, $MinorClassesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MinorClassesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MinorClassesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MinorClassesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> majorClassId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> isDeletable = const Value.absent(),
              }) => MinorClassesCompanion(
                id: id,
                name: name,
                majorClassId: majorClassId,
                createdAt: createdAt,
                isDeletable: isDeletable,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int majorClassId,
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> isDeletable = const Value.absent(),
              }) => MinorClassesCompanion.insert(
                id: id,
                name: name,
                majorClassId: majorClassId,
                createdAt: createdAt,
                isDeletable: isDeletable,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MinorClassesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({majorClassId = false, tasksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (tasksRefs) db.tasks],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (majorClassId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.majorClassId,
                                referencedTable: $$MinorClassesTableReferences
                                    ._majorClassIdTable(db),
                                referencedColumn: $$MinorClassesTableReferences
                                    ._majorClassIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (tasksRefs)
                    await $_getPrefetchedData<
                      MinorClassesData,
                      $MinorClassesTable,
                      Task
                    >(
                      currentTable: table,
                      referencedTable: $$MinorClassesTableReferences
                          ._tasksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MinorClassesTableReferences(
                            db,
                            table,
                            p0,
                          ).tasksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.minorClassId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MinorClassesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MinorClassesTable,
      MinorClassesData,
      $$MinorClassesTableFilterComposer,
      $$MinorClassesTableOrderingComposer,
      $$MinorClassesTableAnnotationComposer,
      $$MinorClassesTableCreateCompanionBuilder,
      $$MinorClassesTableUpdateCompanionBuilder,
      (MinorClassesData, $$MinorClassesTableReferences),
      MinorClassesData,
      PrefetchHooks Function({bool majorClassId, bool tasksRefs})
    >;
typedef $$TasksTableCreateCompanionBuilder =
    TasksCompanion Function({
      Value<int> id,
      required String name,
      required int nfcTagId,
      required int minorClassId,
      Value<DateTime> createdAt,
    });
typedef $$TasksTableUpdateCompanionBuilder =
    TasksCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> nfcTagId,
      Value<int> minorClassId,
      Value<DateTime> createdAt,
    });

final class $$TasksTableReferences
    extends BaseReferences<_$AppDatabase, $TasksTable, Task> {
  $$TasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $NfcTagsTable _nfcTagIdTable(_$AppDatabase db) => db.nfcTags
      .createAlias($_aliasNameGenerator(db.tasks.nfcTagId, db.nfcTags.id));

  $$NfcTagsTableProcessedTableManager get nfcTagId {
    final $_column = $_itemColumn<int>('nfc_tag_id')!;

    final manager = $$NfcTagsTableTableManager(
      $_db,
      $_db.nfcTags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_nfcTagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MinorClassesTable _minorClassIdTable(_$AppDatabase db) =>
      db.minorClasses.createAlias(
        $_aliasNameGenerator(db.tasks.minorClassId, db.minorClasses.id),
      );

  $$MinorClassesTableProcessedTableManager get minorClassId {
    final $_column = $_itemColumn<int>('minor_class_id')!;

    final manager = $$MinorClassesTableTableManager(
      $_db,
      $_db.minorClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_minorClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TaskLogsTable, List<TaskLog>> _taskLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.taskLogs,
    aliasName: $_aliasNameGenerator(db.tasks.id, db.taskLogs.taskId),
  );

  $$TaskLogsTableProcessedTableManager get taskLogsRefs {
    final manager = $$TaskLogsTableTableManager(
      $_db,
      $_db.taskLogs,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$NfcTagsTableFilterComposer get nfcTagId {
    final $$NfcTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfcTagId,
      referencedTable: $db.nfcTags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcTagsTableFilterComposer(
            $db: $db,
            $table: $db.nfcTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MinorClassesTableFilterComposer get minorClassId {
    final $$MinorClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.minorClassId,
      referencedTable: $db.minorClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MinorClassesTableFilterComposer(
            $db: $db,
            $table: $db.minorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> taskLogsRefs(
    Expression<bool> Function($$TaskLogsTableFilterComposer f) f,
  ) {
    final $$TaskLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskLogs,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskLogsTableFilterComposer(
            $db: $db,
            $table: $db.taskLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TasksTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$NfcTagsTableOrderingComposer get nfcTagId {
    final $$NfcTagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfcTagId,
      referencedTable: $db.nfcTags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcTagsTableOrderingComposer(
            $db: $db,
            $table: $db.nfcTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MinorClassesTableOrderingComposer get minorClassId {
    final $$MinorClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.minorClassId,
      referencedTable: $db.minorClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MinorClassesTableOrderingComposer(
            $db: $db,
            $table: $db.minorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$NfcTagsTableAnnotationComposer get nfcTagId {
    final $$NfcTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfcTagId,
      referencedTable: $db.nfcTags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.nfcTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MinorClassesTableAnnotationComposer get minorClassId {
    final $$MinorClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.minorClassId,
      referencedTable: $db.minorClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MinorClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.minorClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> taskLogsRefs<T extends Object>(
    Expression<T> Function($$TaskLogsTableAnnotationComposer a) f,
  ) {
    final $$TaskLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskLogs,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.taskLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTable,
          Task,
          $$TasksTableFilterComposer,
          $$TasksTableOrderingComposer,
          $$TasksTableAnnotationComposer,
          $$TasksTableCreateCompanionBuilder,
          $$TasksTableUpdateCompanionBuilder,
          (Task, $$TasksTableReferences),
          Task,
          PrefetchHooks Function({
            bool nfcTagId,
            bool minorClassId,
            bool taskLogsRefs,
          })
        > {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> nfcTagId = const Value.absent(),
                Value<int> minorClassId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TasksCompanion(
                id: id,
                name: name,
                nfcTagId: nfcTagId,
                minorClassId: minorClassId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int nfcTagId,
                required int minorClassId,
                Value<DateTime> createdAt = const Value.absent(),
              }) => TasksCompanion.insert(
                id: id,
                name: name,
                nfcTagId: nfcTagId,
                minorClassId: minorClassId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$TasksTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({nfcTagId = false, minorClassId = false, taskLogsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (taskLogsRefs) db.taskLogs],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (nfcTagId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.nfcTagId,
                                    referencedTable: $$TasksTableReferences
                                        ._nfcTagIdTable(db),
                                    referencedColumn: $$TasksTableReferences
                                        ._nfcTagIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (minorClassId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.minorClassId,
                                    referencedTable: $$TasksTableReferences
                                        ._minorClassIdTable(db),
                                    referencedColumn: $$TasksTableReferences
                                        ._minorClassIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (taskLogsRefs)
                        await $_getPrefetchedData<Task, $TasksTable, TaskLog>(
                          currentTable: table,
                          referencedTable: $$TasksTableReferences
                              ._taskLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TasksTableReferences(
                                db,
                                table,
                                p0,
                              ).taskLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.taskId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTable,
      Task,
      $$TasksTableFilterComposer,
      $$TasksTableOrderingComposer,
      $$TasksTableAnnotationComposer,
      $$TasksTableCreateCompanionBuilder,
      $$TasksTableUpdateCompanionBuilder,
      (Task, $$TasksTableReferences),
      Task,
      PrefetchHooks Function({
        bool nfcTagId,
        bool minorClassId,
        bool taskLogsRefs,
      })
    >;
typedef $$TaskLogsTableCreateCompanionBuilder =
    TaskLogsCompanion Function({
      Value<int> id,
      required int taskId,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
    });
typedef $$TaskLogsTableUpdateCompanionBuilder =
    TaskLogsCompanion Function({
      Value<int> id,
      Value<int> taskId,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
    });

final class $$TaskLogsTableReferences
    extends BaseReferences<_$AppDatabase, $TaskLogsTable, TaskLog> {
  $$TaskLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TasksTable _taskIdTable(_$AppDatabase db) => db.tasks.createAlias(
    $_aliasNameGenerator(db.taskLogs.taskId, db.tasks.id),
  );

  $$TasksTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<int>('task_id')!;

    final manager = $$TasksTableTableManager(
      $_db,
      $_db.tasks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TaskLogsTableFilterComposer
    extends Composer<_$AppDatabase, $TaskLogsTable> {
  $$TaskLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TasksTableFilterComposer get taskId {
    final $$TasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableFilterComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskLogsTable> {
  $$TaskLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TasksTableOrderingComposer get taskId {
    final $$TasksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableOrderingComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskLogsTable> {
  $$TaskLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  $$TasksTableAnnotationComposer get taskId {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableAnnotationComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaskLogsTable,
          TaskLog,
          $$TaskLogsTableFilterComposer,
          $$TaskLogsTableOrderingComposer,
          $$TaskLogsTableAnnotationComposer,
          $$TaskLogsTableCreateCompanionBuilder,
          $$TaskLogsTableUpdateCompanionBuilder,
          (TaskLog, $$TaskLogsTableReferences),
          TaskLog,
          PrefetchHooks Function({bool taskId})
        > {
  $$TaskLogsTableTableManager(_$AppDatabase db, $TaskLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> taskId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
              }) => TaskLogsCompanion(
                id: id,
                taskId: taskId,
                startedAt: startedAt,
                endedAt: endedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int taskId,
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
              }) => TaskLogsCompanion.insert(
                id: id,
                taskId: taskId,
                startedAt: startedAt,
                endedAt: endedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TaskLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (taskId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.taskId,
                                referencedTable: $$TaskLogsTableReferences
                                    ._taskIdTable(db),
                                referencedColumn: $$TaskLogsTableReferences
                                    ._taskIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TaskLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaskLogsTable,
      TaskLog,
      $$TaskLogsTableFilterComposer,
      $$TaskLogsTableOrderingComposer,
      $$TaskLogsTableAnnotationComposer,
      $$TaskLogsTableCreateCompanionBuilder,
      $$TaskLogsTableUpdateCompanionBuilder,
      (TaskLog, $$TaskLogsTableReferences),
      TaskLog,
      PrefetchHooks Function({bool taskId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DetectedLogsTableTableManager get detectedLogs =>
      $$DetectedLogsTableTableManager(_db, _db.detectedLogs);
  $$NfcTagsTableTableManager get nfcTags =>
      $$NfcTagsTableTableManager(_db, _db.nfcTags);
  $$MajorClassesTableTableManager get majorClasses =>
      $$MajorClassesTableTableManager(_db, _db.majorClasses);
  $$MinorClassesTableTableManager get minorClasses =>
      $$MinorClassesTableTableManager(_db, _db.minorClasses);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
  $$TaskLogsTableTableManager get taskLogs =>
      $$TaskLogsTableTableManager(_db, _db.taskLogs);
}
