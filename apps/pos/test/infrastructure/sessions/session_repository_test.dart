import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/descuento_cuenta.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/sessions/repositories/session_repository_impl.dart';

void main() {
  late AppDatabase database;
  late SessionRepositoryImpl repository;
  late int userId;
  late int rate1;
  late int rate2;
  late int table1;
  late int table2;
  final start = DateTime.utc(2026, 1, 1, 20);

  setUp(() async {
    database = AppDatabase.inMemory();
    repository = SessionRepositoryImpl(database);
    userId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Cajero',
            usuario: 'cajero',
            hashAcceso: 'hash',
          ),
        );
    rate1 = await database
        .into(database.rates)
        .insert(RatesCompanion.insert(nombre: 'Estándar', precioHora: 1500));
    rate2 = await database
        .into(database.rates)
        .insert(RatesCompanion.insert(nombre: 'Premium', precioHora: 2000));
    table1 = await database
        .into(database.billiardTables)
        .insert(
          BilliardTablesCompanion.insert(tarifaId: rate1, nombre: 'Mesa 1'),
        );
    table2 = await database
        .into(database.billiardTables)
        .insert(
          BilliardTablesCompanion.insert(tarifaId: rate2, nombre: 'Mesa 2'),
        );
  });

  tearDown(() => database.close());

  test('starts, pauses, resumes, changes table and finishes', () async {
    final session = await repository.start(
      StartSessionData(
        tableId: table1,
        userId: userId,
        mode: ModalidadSesion.libre,
        contractedMinutes: null,
        at: start,
      ),
    );
    expect(session.precioHora, 1500);

    await repository.pause(session.id, start.add(const Duration(minutes: 10)));
    await repository.resume(session.id, start.add(const Duration(minutes: 20)));
    final changed = await repository.changeTable(
      sessionId: session.id,
      targetTableId: table2,
      at: start.add(const Duration(minutes: 20)),
    );
    expect(changed.mesaId, table2);
    expect(changed.precioHora, 2000);

    final account = await repository.finish(
      FinishSessionData(
        sessionId: session.id,
        userId: userId,
        at: start.add(const Duration(minutes: 30)),
        discount: const DescuentoCuenta(
          tipo: TipoDescuentoCuenta.entradaManual,
          monto: 100,
          horasDescontadas: null,
          precioHora: null,
        ),
      ),
    );

    expect(account.montoTiempo, 583);
    expect(account.montoDescuento, 100);
    expect(account.montoTotal, 483);
    expect(account.estado, 'pendiente');

    final table = await (database.select(
      database.billiardTables,
    )..where((t) => t.id.equals(table2))).getSingle();
    expect(table.estado, 'libre');
    expect(await repository.listOpen(), isEmpty);
  });

  test('does not open two sessions on the same table', () async {
    await repository.start(
      StartSessionData(
        tableId: table1,
        userId: userId,
        mode: ModalidadSesion.libre,
        contractedMinutes: null,
        at: start,
      ),
    );

    await expectLater(
      repository.start(
        StartSessionData(
          tableId: table1,
          userId: userId,
          mode: ModalidadSesion.libre,
          contractedMinutes: null,
          at: start.add(const Duration(minutes: 1)),
        ),
      ),
      throwsA(isA<ConflictError>()),
    );
  });
}
