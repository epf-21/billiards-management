import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';
import 'package:pos/infrastructure/cash/repositories/cash_repository_impl.dart';
import 'package:pos/infrastructure/database/app_database.dart';

void main() {
  late AppDatabase database;
  late CashRepositoryImpl repository;
  late int userId;
  late int accountId;
  final start = DateTime.utc(2026, 1, 1, 20);

  setUp(() async {
    database = AppDatabase.inMemory();
    repository = CashRepositoryImpl(database);
    userId = await database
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
    final sessionId = await database
        .into(database.gameSessions)
        .insert(
          GameSessionsCompanion.insert(
            mesaId: tableId,
            tarifaId: rateId,
            precioHora: 1500,
            abiertaPorUsuarioId: userId,
            iniciadaEn: start,
          ),
        );
    accountId = await database
        .into(database.accounts)
        .insert(
          AccountsCompanion.insert(
            sesionJuegoId: sessionId,
            montoTiempo: 3000,
            montoTotal: 3000,
            creadoEn: Value(start),
          ),
        );
  });

  tearDown(() => database.close());

  test('opens a shift, pays partially, closes with zero difference', () async {
    final shift = await repository.openShift(
      OpenShiftData(
        userId: userId,
        responsableNombre: 'Cajero',
        openingCents: 5000,
        at: start,
      ),
    );
    expect(shift.montoApertura, 5000);
    expect((await repository.currentShift())?.id, shift.id);

    await repository.registerPayment(
      RegisterPaymentData(
        userId: userId,
        cuentaId: accountId,
        ventaId: null,
        metodo: MetodoPago.efectivo,
        amountCents: 1000,
        referencia: null,
        at: start.add(const Duration(minutes: 1)),
      ),
    );
    final pending = await repository.pendingAccounts();
    expect(pending.single.saldo, 2000);

    await repository.registerPayment(
      RegisterPaymentData(
        userId: userId,
        cuentaId: accountId,
        ventaId: null,
        metodo: MetodoPago.qr,
        amountCents: 2000,
        referencia: 'QR-1',
        at: start.add(const Duration(minutes: 2)),
      ),
    );
    expect(await repository.pendingAccounts(), isEmpty);

    final summary = await repository.summary(shift.id);
    expect(summary.efectivoEsperado, 6000);
    expect(summary.tiempoCobrado, 3000);
    expect(summary.porMetodo[MetodoPago.efectivo], 1000);
    expect(summary.porMetodo[MetodoPago.qr], 2000);

    await repository.registerMovement(
      RegisterMovementData(
        userId: userId,
        tipo: TipoMovimientoCaja.retiro,
        amountCents: 500,
        motivo: 'Retiro parcial',
        cuentaId: null,
        ventaId: null,
        at: start.add(const Duration(minutes: 3)),
      ),
    );
    final closed = await repository.closeShift(
      CloseShiftData(
        shiftId: shift.id,
        countedCents: 5500,
        at: start.add(const Duration(minutes: 4)),
      ),
    );
    expect(closed.efectivoEsperado, 5500);
    expect(closed.diferencia, 0);
    expect(await repository.currentShift(), isNull);
  });

  test('rejects a second open shift and payments above the balance', () async {
    final shift = await repository.openShift(
      OpenShiftData(
        userId: userId,
        responsableNombre: null,
        openingCents: 0,
        at: start,
      ),
    );
    await expectLater(
      repository.openShift(
        OpenShiftData(
          userId: userId,
          responsableNombre: null,
          openingCents: 0,
          at: start,
        ),
      ),
      throwsA(isA<ConflictError>()),
    );
    await expectLater(
      repository.registerPayment(
        RegisterPaymentData(
          userId: userId,
          cuentaId: accountId,
          ventaId: null,
          metodo: MetodoPago.efectivo,
          amountCents: 3001,
          referencia: null,
          at: start,
        ),
      ),
      throwsA(isA<ValidationError>()),
    );
    await repository.closeShift(
      CloseShiftData(shiftId: shift.id, countedCents: 0, at: start),
    );
  });

  test('cannot pay without an open shift or to both subjects', () async {
    await expectLater(
      repository.registerPayment(
        RegisterPaymentData(
          userId: userId,
          cuentaId: accountId,
          ventaId: null,
          metodo: MetodoPago.efectivo,
          amountCents: 100,
          referencia: null,
          at: start,
        ),
      ),
      throwsA(isA<ConflictError>()),
    );
    await repository.openShift(
      OpenShiftData(
        userId: userId,
        responsableNombre: null,
        openingCents: 0,
        at: start,
      ),
    );
    await expectLater(
      repository.registerPayment(
        RegisterPaymentData(
          userId: userId,
          cuentaId: accountId,
          ventaId: 99,
          metodo: MetodoPago.efectivo,
          amountCents: 100,
          referencia: null,
          at: start,
        ),
      ),
      throwsA(isA<ValidationError>()),
    );
  });
}
