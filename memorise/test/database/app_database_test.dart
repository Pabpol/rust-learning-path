import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memorise/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('insertar y leer una tarea flexible', () async {
    final id = await db.into(db.tareasTable).insert(
          TareasTableCompanion.insert(
            titulo: 'Llamar al banco',
            fecha: DateTime(2026, 6, 5),
            // horaTipo omitido: usa el default 'ninguna'
          ),
        );

    final tarea = await (db.select(db.tareasTable)
          ..where((t) => t.id.equals(id)))
        .getSingle();

    expect(tarea.titulo, 'Llamar al banco');
    expect(tarea.horaTipo, HoraTipo.ninguna);
    expect(tarea.completada, isFalse);
  });

  test('insertar y leer una tarea con hora fija', () async {
    final id = await db.into(db.tareasTable).insert(
          TareasTableCompanion.insert(
            titulo: 'Llevar auto al mecánico',
            fecha: DateTime(2026, 6, 5),
            horaTipo: Value(HoraTipo.fija),
            horaFijaMinutos: const Value(8 * 60), // 08:00
          ),
        );

    final tarea = await (db.select(db.tareasTable)
          ..where((t) => t.id.equals(id)))
        .getSingle();

    expect(tarea.horaFijaMinutos, 480);
    expect(tarea.horaTipo, HoraTipo.fija);
  });

  test('insertar y leer una alarma', () async {
    final id = await db.into(db.alarmasTable).insert(
          AlarmasTableCompanion.insert(
            horaMinutos: 7 * 60, // 07:00, required int sin Value
            diasSemana: const Value('[1,2,3,4,5]'),
          ),
        );

    final alarma = await (db.select(db.alarmasTable)
          ..where((a) => a.id.equals(id)))
        .getSingle();

    expect(alarma.horaMinutos, 420);
    expect(alarma.activa, isTrue);
    expect(alarma.sonido, 'default');
  });
}
