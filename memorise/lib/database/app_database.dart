import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

// ---------------------------------------------------------------------------
// Tipos compartidos
// ---------------------------------------------------------------------------

enum HoraTipo { fija, bloque, ninguna }

// ---------------------------------------------------------------------------
// Tablas
// ---------------------------------------------------------------------------

class TareasTable extends Table {
  @override
  String get tableName => 'tareas';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get titulo => text().withLength(min: 1, max: 300)();

  /// Fecha a la que pertenece la tarea (solo año/mes/día relevantes).
  DateTimeColumn get fecha => dateTime()();

  TextColumn get horaTipo =>
      textEnum<HoraTipo>().withDefault(const Constant('ninguna'))();

  /// Minutos desde medianoche (0–1439). Null si horaTipo != fija.
  IntColumn get horaFijaMinutos => integer().nullable()();

  /// Minutos desde medianoche. Null si horaTipo != bloque.
  IntColumn get bloqueInicioMinutos => integer().nullable()();
  IntColumn get bloqueFinMinutos => integer().nullable()();

  BoolColumn get completada =>
      boolean().withDefault(const Constant(false))();

  DateTimeColumn get creadaEn =>
      dateTime().withDefault(currentDateAndTime)();
}

class AlarmasTable extends Table {
  @override
  String get tableName => 'alarmas';

  IntColumn get id => integer().autoIncrement()();

  /// Minutos desde medianoche (0–1439).
  IntColumn get horaMinutos => integer()();

  /// JSON array con días ISO 8601: 1=lun … 7=dom. Ej: "[1,3,5]".
  TextColumn get diasSemana => text().withDefault(const Constant('[]'))();

  TextColumn get sonido =>
      text().withDefault(const Constant('default'))();

  BoolColumn get activa =>
      boolean().withDefault(const Constant(true))();

  DateTimeColumn get creadaEn =>
      dateTime().withDefault(currentDateAndTime)();
}

// ---------------------------------------------------------------------------
// Base de datos
// ---------------------------------------------------------------------------

@DriftDatabase(tables: [TareasTable, AlarmasTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Constructor para tests: acepta cualquier QueryExecutor (ej. memoria).
  AppDatabase.forTesting(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'memorise.db'));
    return NativeDatabase.createInBackground(file);
  });
}
