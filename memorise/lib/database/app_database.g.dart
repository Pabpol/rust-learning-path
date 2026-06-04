// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TareasTableTable extends TareasTable
    with TableInfo<$TareasTableTable, TareasTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TareasTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 300,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<HoraTipo, String> horaTipo =
      GeneratedColumn<String>(
        'hora_tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('ninguna'),
      ).withConverter<HoraTipo>($TareasTableTable.$converterhoraTipo);
  static const VerificationMeta _horaFijaMinutosMeta = const VerificationMeta(
    'horaFijaMinutos',
  );
  @override
  late final GeneratedColumn<int> horaFijaMinutos = GeneratedColumn<int>(
    'hora_fija_minutos',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bloqueInicioMinutosMeta =
      const VerificationMeta('bloqueInicioMinutos');
  @override
  late final GeneratedColumn<int> bloqueInicioMinutos = GeneratedColumn<int>(
    'bloque_inicio_minutos',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bloqueFinMinutosMeta = const VerificationMeta(
    'bloqueFinMinutos',
  );
  @override
  late final GeneratedColumn<int> bloqueFinMinutos = GeneratedColumn<int>(
    'bloque_fin_minutos',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completadaMeta = const VerificationMeta(
    'completada',
  );
  @override
  late final GeneratedColumn<bool> completada = GeneratedColumn<bool>(
    'completada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _creadaEnMeta = const VerificationMeta(
    'creadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadaEn = GeneratedColumn<DateTime>(
    'creada_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    titulo,
    fecha,
    horaTipo,
    horaFijaMinutos,
    bloqueInicioMinutos,
    bloqueFinMinutos,
    completada,
    creadaEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tareas';
  @override
  VerificationContext validateIntegrity(
    Insertable<TareasTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('hora_fija_minutos')) {
      context.handle(
        _horaFijaMinutosMeta,
        horaFijaMinutos.isAcceptableOrUnknown(
          data['hora_fija_minutos']!,
          _horaFijaMinutosMeta,
        ),
      );
    }
    if (data.containsKey('bloque_inicio_minutos')) {
      context.handle(
        _bloqueInicioMinutosMeta,
        bloqueInicioMinutos.isAcceptableOrUnknown(
          data['bloque_inicio_minutos']!,
          _bloqueInicioMinutosMeta,
        ),
      );
    }
    if (data.containsKey('bloque_fin_minutos')) {
      context.handle(
        _bloqueFinMinutosMeta,
        bloqueFinMinutos.isAcceptableOrUnknown(
          data['bloque_fin_minutos']!,
          _bloqueFinMinutosMeta,
        ),
      );
    }
    if (data.containsKey('completada')) {
      context.handle(
        _completadaMeta,
        completada.isAcceptableOrUnknown(data['completada']!, _completadaMeta),
      );
    }
    if (data.containsKey('creada_en')) {
      context.handle(
        _creadaEnMeta,
        creadaEn.isAcceptableOrUnknown(data['creada_en']!, _creadaEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TareasTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TareasTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      horaTipo: $TareasTableTable.$converterhoraTipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}hora_tipo'],
        )!,
      ),
      horaFijaMinutos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hora_fija_minutos'],
      ),
      bloqueInicioMinutos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bloque_inicio_minutos'],
      ),
      bloqueFinMinutos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bloque_fin_minutos'],
      ),
      completada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completada'],
      )!,
      creadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creada_en'],
      )!,
    );
  }

  @override
  $TareasTableTable createAlias(String alias) {
    return $TareasTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<HoraTipo, String, String> $converterhoraTipo =
      const EnumNameConverter<HoraTipo>(HoraTipo.values);
}

class TareasTableData extends DataClass implements Insertable<TareasTableData> {
  final int id;
  final String titulo;

  /// Fecha a la que pertenece la tarea (solo año/mes/día relevantes).
  final DateTime fecha;
  final HoraTipo horaTipo;

  /// Minutos desde medianoche (0–1439). Null si horaTipo != fija.
  final int? horaFijaMinutos;

  /// Minutos desde medianoche. Null si horaTipo != bloque.
  final int? bloqueInicioMinutos;
  final int? bloqueFinMinutos;
  final bool completada;
  final DateTime creadaEn;
  const TareasTableData({
    required this.id,
    required this.titulo,
    required this.fecha,
    required this.horaTipo,
    this.horaFijaMinutos,
    this.bloqueInicioMinutos,
    this.bloqueFinMinutos,
    required this.completada,
    required this.creadaEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['titulo'] = Variable<String>(titulo);
    map['fecha'] = Variable<DateTime>(fecha);
    {
      map['hora_tipo'] = Variable<String>(
        $TareasTableTable.$converterhoraTipo.toSql(horaTipo),
      );
    }
    if (!nullToAbsent || horaFijaMinutos != null) {
      map['hora_fija_minutos'] = Variable<int>(horaFijaMinutos);
    }
    if (!nullToAbsent || bloqueInicioMinutos != null) {
      map['bloque_inicio_minutos'] = Variable<int>(bloqueInicioMinutos);
    }
    if (!nullToAbsent || bloqueFinMinutos != null) {
      map['bloque_fin_minutos'] = Variable<int>(bloqueFinMinutos);
    }
    map['completada'] = Variable<bool>(completada);
    map['creada_en'] = Variable<DateTime>(creadaEn);
    return map;
  }

  TareasTableCompanion toCompanion(bool nullToAbsent) {
    return TareasTableCompanion(
      id: Value(id),
      titulo: Value(titulo),
      fecha: Value(fecha),
      horaTipo: Value(horaTipo),
      horaFijaMinutos: horaFijaMinutos == null && nullToAbsent
          ? const Value.absent()
          : Value(horaFijaMinutos),
      bloqueInicioMinutos: bloqueInicioMinutos == null && nullToAbsent
          ? const Value.absent()
          : Value(bloqueInicioMinutos),
      bloqueFinMinutos: bloqueFinMinutos == null && nullToAbsent
          ? const Value.absent()
          : Value(bloqueFinMinutos),
      completada: Value(completada),
      creadaEn: Value(creadaEn),
    );
  }

  factory TareasTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TareasTableData(
      id: serializer.fromJson<int>(json['id']),
      titulo: serializer.fromJson<String>(json['titulo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      horaTipo: $TareasTableTable.$converterhoraTipo.fromJson(
        serializer.fromJson<String>(json['horaTipo']),
      ),
      horaFijaMinutos: serializer.fromJson<int?>(json['horaFijaMinutos']),
      bloqueInicioMinutos: serializer.fromJson<int?>(
        json['bloqueInicioMinutos'],
      ),
      bloqueFinMinutos: serializer.fromJson<int?>(json['bloqueFinMinutos']),
      completada: serializer.fromJson<bool>(json['completada']),
      creadaEn: serializer.fromJson<DateTime>(json['creadaEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'titulo': serializer.toJson<String>(titulo),
      'fecha': serializer.toJson<DateTime>(fecha),
      'horaTipo': serializer.toJson<String>(
        $TareasTableTable.$converterhoraTipo.toJson(horaTipo),
      ),
      'horaFijaMinutos': serializer.toJson<int?>(horaFijaMinutos),
      'bloqueInicioMinutos': serializer.toJson<int?>(bloqueInicioMinutos),
      'bloqueFinMinutos': serializer.toJson<int?>(bloqueFinMinutos),
      'completada': serializer.toJson<bool>(completada),
      'creadaEn': serializer.toJson<DateTime>(creadaEn),
    };
  }

  TareasTableData copyWith({
    int? id,
    String? titulo,
    DateTime? fecha,
    HoraTipo? horaTipo,
    Value<int?> horaFijaMinutos = const Value.absent(),
    Value<int?> bloqueInicioMinutos = const Value.absent(),
    Value<int?> bloqueFinMinutos = const Value.absent(),
    bool? completada,
    DateTime? creadaEn,
  }) => TareasTableData(
    id: id ?? this.id,
    titulo: titulo ?? this.titulo,
    fecha: fecha ?? this.fecha,
    horaTipo: horaTipo ?? this.horaTipo,
    horaFijaMinutos: horaFijaMinutos.present
        ? horaFijaMinutos.value
        : this.horaFijaMinutos,
    bloqueInicioMinutos: bloqueInicioMinutos.present
        ? bloqueInicioMinutos.value
        : this.bloqueInicioMinutos,
    bloqueFinMinutos: bloqueFinMinutos.present
        ? bloqueFinMinutos.value
        : this.bloqueFinMinutos,
    completada: completada ?? this.completada,
    creadaEn: creadaEn ?? this.creadaEn,
  );
  TareasTableData copyWithCompanion(TareasTableCompanion data) {
    return TareasTableData(
      id: data.id.present ? data.id.value : this.id,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      horaTipo: data.horaTipo.present ? data.horaTipo.value : this.horaTipo,
      horaFijaMinutos: data.horaFijaMinutos.present
          ? data.horaFijaMinutos.value
          : this.horaFijaMinutos,
      bloqueInicioMinutos: data.bloqueInicioMinutos.present
          ? data.bloqueInicioMinutos.value
          : this.bloqueInicioMinutos,
      bloqueFinMinutos: data.bloqueFinMinutos.present
          ? data.bloqueFinMinutos.value
          : this.bloqueFinMinutos,
      completada: data.completada.present
          ? data.completada.value
          : this.completada,
      creadaEn: data.creadaEn.present ? data.creadaEn.value : this.creadaEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TareasTableData(')
          ..write('id: $id, ')
          ..write('titulo: $titulo, ')
          ..write('fecha: $fecha, ')
          ..write('horaTipo: $horaTipo, ')
          ..write('horaFijaMinutos: $horaFijaMinutos, ')
          ..write('bloqueInicioMinutos: $bloqueInicioMinutos, ')
          ..write('bloqueFinMinutos: $bloqueFinMinutos, ')
          ..write('completada: $completada, ')
          ..write('creadaEn: $creadaEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    titulo,
    fecha,
    horaTipo,
    horaFijaMinutos,
    bloqueInicioMinutos,
    bloqueFinMinutos,
    completada,
    creadaEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TareasTableData &&
          other.id == this.id &&
          other.titulo == this.titulo &&
          other.fecha == this.fecha &&
          other.horaTipo == this.horaTipo &&
          other.horaFijaMinutos == this.horaFijaMinutos &&
          other.bloqueInicioMinutos == this.bloqueInicioMinutos &&
          other.bloqueFinMinutos == this.bloqueFinMinutos &&
          other.completada == this.completada &&
          other.creadaEn == this.creadaEn);
}

class TareasTableCompanion extends UpdateCompanion<TareasTableData> {
  final Value<int> id;
  final Value<String> titulo;
  final Value<DateTime> fecha;
  final Value<HoraTipo> horaTipo;
  final Value<int?> horaFijaMinutos;
  final Value<int?> bloqueInicioMinutos;
  final Value<int?> bloqueFinMinutos;
  final Value<bool> completada;
  final Value<DateTime> creadaEn;
  const TareasTableCompanion({
    this.id = const Value.absent(),
    this.titulo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.horaTipo = const Value.absent(),
    this.horaFijaMinutos = const Value.absent(),
    this.bloqueInicioMinutos = const Value.absent(),
    this.bloqueFinMinutos = const Value.absent(),
    this.completada = const Value.absent(),
    this.creadaEn = const Value.absent(),
  });
  TareasTableCompanion.insert({
    this.id = const Value.absent(),
    required String titulo,
    required DateTime fecha,
    this.horaTipo = const Value.absent(),
    this.horaFijaMinutos = const Value.absent(),
    this.bloqueInicioMinutos = const Value.absent(),
    this.bloqueFinMinutos = const Value.absent(),
    this.completada = const Value.absent(),
    this.creadaEn = const Value.absent(),
  }) : titulo = Value(titulo),
       fecha = Value(fecha);
  static Insertable<TareasTableData> custom({
    Expression<int>? id,
    Expression<String>? titulo,
    Expression<DateTime>? fecha,
    Expression<String>? horaTipo,
    Expression<int>? horaFijaMinutos,
    Expression<int>? bloqueInicioMinutos,
    Expression<int>? bloqueFinMinutos,
    Expression<bool>? completada,
    Expression<DateTime>? creadaEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titulo != null) 'titulo': titulo,
      if (fecha != null) 'fecha': fecha,
      if (horaTipo != null) 'hora_tipo': horaTipo,
      if (horaFijaMinutos != null) 'hora_fija_minutos': horaFijaMinutos,
      if (bloqueInicioMinutos != null)
        'bloque_inicio_minutos': bloqueInicioMinutos,
      if (bloqueFinMinutos != null) 'bloque_fin_minutos': bloqueFinMinutos,
      if (completada != null) 'completada': completada,
      if (creadaEn != null) 'creada_en': creadaEn,
    });
  }

  TareasTableCompanion copyWith({
    Value<int>? id,
    Value<String>? titulo,
    Value<DateTime>? fecha,
    Value<HoraTipo>? horaTipo,
    Value<int?>? horaFijaMinutos,
    Value<int?>? bloqueInicioMinutos,
    Value<int?>? bloqueFinMinutos,
    Value<bool>? completada,
    Value<DateTime>? creadaEn,
  }) {
    return TareasTableCompanion(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      fecha: fecha ?? this.fecha,
      horaTipo: horaTipo ?? this.horaTipo,
      horaFijaMinutos: horaFijaMinutos ?? this.horaFijaMinutos,
      bloqueInicioMinutos: bloqueInicioMinutos ?? this.bloqueInicioMinutos,
      bloqueFinMinutos: bloqueFinMinutos ?? this.bloqueFinMinutos,
      completada: completada ?? this.completada,
      creadaEn: creadaEn ?? this.creadaEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (horaTipo.present) {
      map['hora_tipo'] = Variable<String>(
        $TareasTableTable.$converterhoraTipo.toSql(horaTipo.value),
      );
    }
    if (horaFijaMinutos.present) {
      map['hora_fija_minutos'] = Variable<int>(horaFijaMinutos.value);
    }
    if (bloqueInicioMinutos.present) {
      map['bloque_inicio_minutos'] = Variable<int>(bloqueInicioMinutos.value);
    }
    if (bloqueFinMinutos.present) {
      map['bloque_fin_minutos'] = Variable<int>(bloqueFinMinutos.value);
    }
    if (completada.present) {
      map['completada'] = Variable<bool>(completada.value);
    }
    if (creadaEn.present) {
      map['creada_en'] = Variable<DateTime>(creadaEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TareasTableCompanion(')
          ..write('id: $id, ')
          ..write('titulo: $titulo, ')
          ..write('fecha: $fecha, ')
          ..write('horaTipo: $horaTipo, ')
          ..write('horaFijaMinutos: $horaFijaMinutos, ')
          ..write('bloqueInicioMinutos: $bloqueInicioMinutos, ')
          ..write('bloqueFinMinutos: $bloqueFinMinutos, ')
          ..write('completada: $completada, ')
          ..write('creadaEn: $creadaEn')
          ..write(')'))
        .toString();
  }
}

class $AlarmasTableTable extends AlarmasTable
    with TableInfo<$AlarmasTableTable, AlarmasTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlarmasTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _horaMinutosMeta = const VerificationMeta(
    'horaMinutos',
  );
  @override
  late final GeneratedColumn<int> horaMinutos = GeneratedColumn<int>(
    'hora_minutos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diasSemanaMeta = const VerificationMeta(
    'diasSemana',
  );
  @override
  late final GeneratedColumn<String> diasSemana = GeneratedColumn<String>(
    'dias_semana',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _sonidoMeta = const VerificationMeta('sonido');
  @override
  late final GeneratedColumn<String> sonido = GeneratedColumn<String>(
    'sonido',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('default'),
  );
  static const VerificationMeta _activaMeta = const VerificationMeta('activa');
  @override
  late final GeneratedColumn<bool> activa = GeneratedColumn<bool>(
    'activa',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activa" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadaEnMeta = const VerificationMeta(
    'creadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadaEn = GeneratedColumn<DateTime>(
    'creada_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    horaMinutos,
    diasSemana,
    sonido,
    activa,
    creadaEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alarmas';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlarmasTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hora_minutos')) {
      context.handle(
        _horaMinutosMeta,
        horaMinutos.isAcceptableOrUnknown(
          data['hora_minutos']!,
          _horaMinutosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_horaMinutosMeta);
    }
    if (data.containsKey('dias_semana')) {
      context.handle(
        _diasSemanaMeta,
        diasSemana.isAcceptableOrUnknown(data['dias_semana']!, _diasSemanaMeta),
      );
    }
    if (data.containsKey('sonido')) {
      context.handle(
        _sonidoMeta,
        sonido.isAcceptableOrUnknown(data['sonido']!, _sonidoMeta),
      );
    }
    if (data.containsKey('activa')) {
      context.handle(
        _activaMeta,
        activa.isAcceptableOrUnknown(data['activa']!, _activaMeta),
      );
    }
    if (data.containsKey('creada_en')) {
      context.handle(
        _creadaEnMeta,
        creadaEn.isAcceptableOrUnknown(data['creada_en']!, _creadaEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlarmasTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlarmasTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      horaMinutos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hora_minutos'],
      )!,
      diasSemana: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dias_semana'],
      )!,
      sonido: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sonido'],
      )!,
      activa: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activa'],
      )!,
      creadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creada_en'],
      )!,
    );
  }

  @override
  $AlarmasTableTable createAlias(String alias) {
    return $AlarmasTableTable(attachedDatabase, alias);
  }
}

class AlarmasTableData extends DataClass
    implements Insertable<AlarmasTableData> {
  final int id;

  /// Minutos desde medianoche (0–1439).
  final int horaMinutos;

  /// JSON array con días ISO 8601: 1=lun … 7=dom. Ej: "[1,3,5]".
  final String diasSemana;
  final String sonido;
  final bool activa;
  final DateTime creadaEn;
  const AlarmasTableData({
    required this.id,
    required this.horaMinutos,
    required this.diasSemana,
    required this.sonido,
    required this.activa,
    required this.creadaEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['hora_minutos'] = Variable<int>(horaMinutos);
    map['dias_semana'] = Variable<String>(diasSemana);
    map['sonido'] = Variable<String>(sonido);
    map['activa'] = Variable<bool>(activa);
    map['creada_en'] = Variable<DateTime>(creadaEn);
    return map;
  }

  AlarmasTableCompanion toCompanion(bool nullToAbsent) {
    return AlarmasTableCompanion(
      id: Value(id),
      horaMinutos: Value(horaMinutos),
      diasSemana: Value(diasSemana),
      sonido: Value(sonido),
      activa: Value(activa),
      creadaEn: Value(creadaEn),
    );
  }

  factory AlarmasTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlarmasTableData(
      id: serializer.fromJson<int>(json['id']),
      horaMinutos: serializer.fromJson<int>(json['horaMinutos']),
      diasSemana: serializer.fromJson<String>(json['diasSemana']),
      sonido: serializer.fromJson<String>(json['sonido']),
      activa: serializer.fromJson<bool>(json['activa']),
      creadaEn: serializer.fromJson<DateTime>(json['creadaEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'horaMinutos': serializer.toJson<int>(horaMinutos),
      'diasSemana': serializer.toJson<String>(diasSemana),
      'sonido': serializer.toJson<String>(sonido),
      'activa': serializer.toJson<bool>(activa),
      'creadaEn': serializer.toJson<DateTime>(creadaEn),
    };
  }

  AlarmasTableData copyWith({
    int? id,
    int? horaMinutos,
    String? diasSemana,
    String? sonido,
    bool? activa,
    DateTime? creadaEn,
  }) => AlarmasTableData(
    id: id ?? this.id,
    horaMinutos: horaMinutos ?? this.horaMinutos,
    diasSemana: diasSemana ?? this.diasSemana,
    sonido: sonido ?? this.sonido,
    activa: activa ?? this.activa,
    creadaEn: creadaEn ?? this.creadaEn,
  );
  AlarmasTableData copyWithCompanion(AlarmasTableCompanion data) {
    return AlarmasTableData(
      id: data.id.present ? data.id.value : this.id,
      horaMinutos: data.horaMinutos.present
          ? data.horaMinutos.value
          : this.horaMinutos,
      diasSemana: data.diasSemana.present
          ? data.diasSemana.value
          : this.diasSemana,
      sonido: data.sonido.present ? data.sonido.value : this.sonido,
      activa: data.activa.present ? data.activa.value : this.activa,
      creadaEn: data.creadaEn.present ? data.creadaEn.value : this.creadaEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlarmasTableData(')
          ..write('id: $id, ')
          ..write('horaMinutos: $horaMinutos, ')
          ..write('diasSemana: $diasSemana, ')
          ..write('sonido: $sonido, ')
          ..write('activa: $activa, ')
          ..write('creadaEn: $creadaEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, horaMinutos, diasSemana, sonido, activa, creadaEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlarmasTableData &&
          other.id == this.id &&
          other.horaMinutos == this.horaMinutos &&
          other.diasSemana == this.diasSemana &&
          other.sonido == this.sonido &&
          other.activa == this.activa &&
          other.creadaEn == this.creadaEn);
}

class AlarmasTableCompanion extends UpdateCompanion<AlarmasTableData> {
  final Value<int> id;
  final Value<int> horaMinutos;
  final Value<String> diasSemana;
  final Value<String> sonido;
  final Value<bool> activa;
  final Value<DateTime> creadaEn;
  const AlarmasTableCompanion({
    this.id = const Value.absent(),
    this.horaMinutos = const Value.absent(),
    this.diasSemana = const Value.absent(),
    this.sonido = const Value.absent(),
    this.activa = const Value.absent(),
    this.creadaEn = const Value.absent(),
  });
  AlarmasTableCompanion.insert({
    this.id = const Value.absent(),
    required int horaMinutos,
    this.diasSemana = const Value.absent(),
    this.sonido = const Value.absent(),
    this.activa = const Value.absent(),
    this.creadaEn = const Value.absent(),
  }) : horaMinutos = Value(horaMinutos);
  static Insertable<AlarmasTableData> custom({
    Expression<int>? id,
    Expression<int>? horaMinutos,
    Expression<String>? diasSemana,
    Expression<String>? sonido,
    Expression<bool>? activa,
    Expression<DateTime>? creadaEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (horaMinutos != null) 'hora_minutos': horaMinutos,
      if (diasSemana != null) 'dias_semana': diasSemana,
      if (sonido != null) 'sonido': sonido,
      if (activa != null) 'activa': activa,
      if (creadaEn != null) 'creada_en': creadaEn,
    });
  }

  AlarmasTableCompanion copyWith({
    Value<int>? id,
    Value<int>? horaMinutos,
    Value<String>? diasSemana,
    Value<String>? sonido,
    Value<bool>? activa,
    Value<DateTime>? creadaEn,
  }) {
    return AlarmasTableCompanion(
      id: id ?? this.id,
      horaMinutos: horaMinutos ?? this.horaMinutos,
      diasSemana: diasSemana ?? this.diasSemana,
      sonido: sonido ?? this.sonido,
      activa: activa ?? this.activa,
      creadaEn: creadaEn ?? this.creadaEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (horaMinutos.present) {
      map['hora_minutos'] = Variable<int>(horaMinutos.value);
    }
    if (diasSemana.present) {
      map['dias_semana'] = Variable<String>(diasSemana.value);
    }
    if (sonido.present) {
      map['sonido'] = Variable<String>(sonido.value);
    }
    if (activa.present) {
      map['activa'] = Variable<bool>(activa.value);
    }
    if (creadaEn.present) {
      map['creada_en'] = Variable<DateTime>(creadaEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlarmasTableCompanion(')
          ..write('id: $id, ')
          ..write('horaMinutos: $horaMinutos, ')
          ..write('diasSemana: $diasSemana, ')
          ..write('sonido: $sonido, ')
          ..write('activa: $activa, ')
          ..write('creadaEn: $creadaEn')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TareasTableTable tareasTable = $TareasTableTable(this);
  late final $AlarmasTableTable alarmasTable = $AlarmasTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tareasTable,
    alarmasTable,
  ];
}

typedef $$TareasTableTableCreateCompanionBuilder =
    TareasTableCompanion Function({
      Value<int> id,
      required String titulo,
      required DateTime fecha,
      Value<HoraTipo> horaTipo,
      Value<int?> horaFijaMinutos,
      Value<int?> bloqueInicioMinutos,
      Value<int?> bloqueFinMinutos,
      Value<bool> completada,
      Value<DateTime> creadaEn,
    });
typedef $$TareasTableTableUpdateCompanionBuilder =
    TareasTableCompanion Function({
      Value<int> id,
      Value<String> titulo,
      Value<DateTime> fecha,
      Value<HoraTipo> horaTipo,
      Value<int?> horaFijaMinutos,
      Value<int?> bloqueInicioMinutos,
      Value<int?> bloqueFinMinutos,
      Value<bool> completada,
      Value<DateTime> creadaEn,
    });

class $$TareasTableTableFilterComposer
    extends Composer<_$AppDatabase, $TareasTableTable> {
  $$TareasTableTableFilterComposer({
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

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<HoraTipo, HoraTipo, String> get horaTipo =>
      $composableBuilder(
        column: $table.horaTipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get horaFijaMinutos => $composableBuilder(
    column: $table.horaFijaMinutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bloqueInicioMinutos => $composableBuilder(
    column: $table.bloqueInicioMinutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bloqueFinMinutos => $composableBuilder(
    column: $table.bloqueFinMinutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completada => $composableBuilder(
    column: $table.completada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadaEn => $composableBuilder(
    column: $table.creadaEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TareasTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TareasTableTable> {
  $$TareasTableTableOrderingComposer({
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

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get horaTipo => $composableBuilder(
    column: $table.horaTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get horaFijaMinutos => $composableBuilder(
    column: $table.horaFijaMinutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bloqueInicioMinutos => $composableBuilder(
    column: $table.bloqueInicioMinutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bloqueFinMinutos => $composableBuilder(
    column: $table.bloqueFinMinutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completada => $composableBuilder(
    column: $table.completada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadaEn => $composableBuilder(
    column: $table.creadaEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TareasTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TareasTableTable> {
  $$TareasTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumnWithTypeConverter<HoraTipo, String> get horaTipo =>
      $composableBuilder(column: $table.horaTipo, builder: (column) => column);

  GeneratedColumn<int> get horaFijaMinutos => $composableBuilder(
    column: $table.horaFijaMinutos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bloqueInicioMinutos => $composableBuilder(
    column: $table.bloqueInicioMinutos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bloqueFinMinutos => $composableBuilder(
    column: $table.bloqueFinMinutos,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get completada => $composableBuilder(
    column: $table.completada,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get creadaEn =>
      $composableBuilder(column: $table.creadaEn, builder: (column) => column);
}

class $$TareasTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TareasTableTable,
          TareasTableData,
          $$TareasTableTableFilterComposer,
          $$TareasTableTableOrderingComposer,
          $$TareasTableTableAnnotationComposer,
          $$TareasTableTableCreateCompanionBuilder,
          $$TareasTableTableUpdateCompanionBuilder,
          (
            TareasTableData,
            BaseReferences<_$AppDatabase, $TareasTableTable, TareasTableData>,
          ),
          TareasTableData,
          PrefetchHooks Function()
        > {
  $$TareasTableTableTableManager(_$AppDatabase db, $TareasTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TareasTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TareasTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TareasTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<HoraTipo> horaTipo = const Value.absent(),
                Value<int?> horaFijaMinutos = const Value.absent(),
                Value<int?> bloqueInicioMinutos = const Value.absent(),
                Value<int?> bloqueFinMinutos = const Value.absent(),
                Value<bool> completada = const Value.absent(),
                Value<DateTime> creadaEn = const Value.absent(),
              }) => TareasTableCompanion(
                id: id,
                titulo: titulo,
                fecha: fecha,
                horaTipo: horaTipo,
                horaFijaMinutos: horaFijaMinutos,
                bloqueInicioMinutos: bloqueInicioMinutos,
                bloqueFinMinutos: bloqueFinMinutos,
                completada: completada,
                creadaEn: creadaEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String titulo,
                required DateTime fecha,
                Value<HoraTipo> horaTipo = const Value.absent(),
                Value<int?> horaFijaMinutos = const Value.absent(),
                Value<int?> bloqueInicioMinutos = const Value.absent(),
                Value<int?> bloqueFinMinutos = const Value.absent(),
                Value<bool> completada = const Value.absent(),
                Value<DateTime> creadaEn = const Value.absent(),
              }) => TareasTableCompanion.insert(
                id: id,
                titulo: titulo,
                fecha: fecha,
                horaTipo: horaTipo,
                horaFijaMinutos: horaFijaMinutos,
                bloqueInicioMinutos: bloqueInicioMinutos,
                bloqueFinMinutos: bloqueFinMinutos,
                completada: completada,
                creadaEn: creadaEn,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TareasTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TareasTableTable,
      TareasTableData,
      $$TareasTableTableFilterComposer,
      $$TareasTableTableOrderingComposer,
      $$TareasTableTableAnnotationComposer,
      $$TareasTableTableCreateCompanionBuilder,
      $$TareasTableTableUpdateCompanionBuilder,
      (
        TareasTableData,
        BaseReferences<_$AppDatabase, $TareasTableTable, TareasTableData>,
      ),
      TareasTableData,
      PrefetchHooks Function()
    >;
typedef $$AlarmasTableTableCreateCompanionBuilder =
    AlarmasTableCompanion Function({
      Value<int> id,
      required int horaMinutos,
      Value<String> diasSemana,
      Value<String> sonido,
      Value<bool> activa,
      Value<DateTime> creadaEn,
    });
typedef $$AlarmasTableTableUpdateCompanionBuilder =
    AlarmasTableCompanion Function({
      Value<int> id,
      Value<int> horaMinutos,
      Value<String> diasSemana,
      Value<String> sonido,
      Value<bool> activa,
      Value<DateTime> creadaEn,
    });

class $$AlarmasTableTableFilterComposer
    extends Composer<_$AppDatabase, $AlarmasTableTable> {
  $$AlarmasTableTableFilterComposer({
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

  ColumnFilters<int> get horaMinutos => $composableBuilder(
    column: $table.horaMinutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diasSemana => $composableBuilder(
    column: $table.diasSemana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sonido => $composableBuilder(
    column: $table.sonido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadaEn => $composableBuilder(
    column: $table.creadaEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlarmasTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AlarmasTableTable> {
  $$AlarmasTableTableOrderingComposer({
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

  ColumnOrderings<int> get horaMinutos => $composableBuilder(
    column: $table.horaMinutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diasSemana => $composableBuilder(
    column: $table.diasSemana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sonido => $composableBuilder(
    column: $table.sonido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadaEn => $composableBuilder(
    column: $table.creadaEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlarmasTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlarmasTableTable> {
  $$AlarmasTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get horaMinutos => $composableBuilder(
    column: $table.horaMinutos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diasSemana => $composableBuilder(
    column: $table.diasSemana,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sonido =>
      $composableBuilder(column: $table.sonido, builder: (column) => column);

  GeneratedColumn<bool> get activa =>
      $composableBuilder(column: $table.activa, builder: (column) => column);

  GeneratedColumn<DateTime> get creadaEn =>
      $composableBuilder(column: $table.creadaEn, builder: (column) => column);
}

class $$AlarmasTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlarmasTableTable,
          AlarmasTableData,
          $$AlarmasTableTableFilterComposer,
          $$AlarmasTableTableOrderingComposer,
          $$AlarmasTableTableAnnotationComposer,
          $$AlarmasTableTableCreateCompanionBuilder,
          $$AlarmasTableTableUpdateCompanionBuilder,
          (
            AlarmasTableData,
            BaseReferences<_$AppDatabase, $AlarmasTableTable, AlarmasTableData>,
          ),
          AlarmasTableData,
          PrefetchHooks Function()
        > {
  $$AlarmasTableTableTableManager(_$AppDatabase db, $AlarmasTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlarmasTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlarmasTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlarmasTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> horaMinutos = const Value.absent(),
                Value<String> diasSemana = const Value.absent(),
                Value<String> sonido = const Value.absent(),
                Value<bool> activa = const Value.absent(),
                Value<DateTime> creadaEn = const Value.absent(),
              }) => AlarmasTableCompanion(
                id: id,
                horaMinutos: horaMinutos,
                diasSemana: diasSemana,
                sonido: sonido,
                activa: activa,
                creadaEn: creadaEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int horaMinutos,
                Value<String> diasSemana = const Value.absent(),
                Value<String> sonido = const Value.absent(),
                Value<bool> activa = const Value.absent(),
                Value<DateTime> creadaEn = const Value.absent(),
              }) => AlarmasTableCompanion.insert(
                id: id,
                horaMinutos: horaMinutos,
                diasSemana: diasSemana,
                sonido: sonido,
                activa: activa,
                creadaEn: creadaEn,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlarmasTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlarmasTableTable,
      AlarmasTableData,
      $$AlarmasTableTableFilterComposer,
      $$AlarmasTableTableOrderingComposer,
      $$AlarmasTableTableAnnotationComposer,
      $$AlarmasTableTableCreateCompanionBuilder,
      $$AlarmasTableTableUpdateCompanionBuilder,
      (
        AlarmasTableData,
        BaseReferences<_$AppDatabase, $AlarmasTableTable, AlarmasTableData>,
      ),
      AlarmasTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TareasTableTableTableManager get tareasTable =>
      $$TareasTableTableTableManager(_db, _db.tareasTable);
  $$AlarmasTableTableTableManager get alarmasTable =>
      $$AlarmasTableTableTableManager(_db, _db.alarmasTable);
}
