import 'package:flutter_test/flutter_test.dart';
import 'package:pos/application/sessions/usecases/iniciar_sesion.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/infrastructure/cash/repositories/cash_repository_impl.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/sessions/repositories/session_repository_impl.dart';

void main() {
  test('a session cannot start without an open cash shift', () async {
    final database = AppDatabase.inMemory();
    addTearDown(database.close);
    final cash = CashRepositoryImpl(database);
    final sessions = SessionRepositoryImpl(database);
    final start = DateTime.utc(2026, 1, 1, 20);
    final userId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Cajero',
            usuario: 'cajero',
            hashAcceso: 'hash',
          ),
        );
    final rateId = await database
        .into(database.rates)
        .insert(RatesCompanion.insert(nombre: 'Estándar', precioHora: 1500));
    final tableId = await database
        .into(database.billiardTables)
        .insert(
          BilliardTablesCompanion.insert(tarifaId: rateId, nombre: 'Mesa 1'),
        );
    final usecase = IniciarSesion(
      sessions,
      () => start,
      () async => await cash.currentShift() != null,
    );

    await expectLater(
      usecase(tableId: tableId, userId: userId, mode: ModalidadSesion.libre),
      throwsA(isA<ConflictError>()),
    );

    await cash.openShift(
      OpenShiftData(
        userId: userId,
        responsableNombre: null,
        openingCents: 0,
        at: start,
      ),
    );
    final session = await usecase(
      tableId: tableId,
      userId: userId,
      mode: ModalidadSesion.libre,
    );
    expect(session.mesaId, tableId);
  });
}
