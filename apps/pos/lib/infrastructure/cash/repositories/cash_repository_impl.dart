import 'package:drift/drift.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/cierre_caja.dart';
import 'package:pos/domain/cash/entities/cuenta_pendiente.dart';
import 'package:pos/domain/cash/entities/estado_turno_caja.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/domain/cash/entities/resumen_caja.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';
import 'package:pos/domain/cash/rules/cash_rules.dart';
import 'package:pos/infrastructure/cash/drift/cash_dao.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class CashRepositoryImpl implements CashRepository {
  CashRepositoryImpl(this._database) : _dao = CashDao(_database);

  final AppDatabase _database;
  final CashDao _dao;

  @override
  Future<TurnoCaja?> currentShift() async {
    final row = await _dao.currentShift();
    return row == null ? null : _dao.toShift(row);
  }

  @override
  Future<TurnoCaja> openShift(OpenShiftData data) {
    if (data.openingCents < 0) {
      throw const ValidationError(
        'El fondo de apertura no puede ser negativo.',
      );
    }
    return _database.transaction(() async {
      if (await _dao.currentShift() != null) {
        throw const ConflictError('Ya existe un turno de caja abierto.');
      }
      final id = await _database
          .into(_database.cashShifts)
          .insert(
            CashShiftsCompanion.insert(
              abiertoPorUsuarioId: data.userId,
              responsableNombre: Value(data.responsableNombre),
              montoApertura: Value(data.openingCents),
              abiertoEn: Value(data.at),
            ),
          );
      final row = await _dao.shiftById(id);
      if (row == null) throw const NotFoundError('Turno no encontrado.');
      return _dao.toShift(row);
    });
  }

  @override
  Future<CierreCaja> closeShift(CloseShiftData data) {
    if (data.countedCents < 0) {
      throw const ValidationError('El efectivo contado no puede ser negativo.');
    }
    return _database.transaction(() async {
      final row = await _dao.shiftById(data.shiftId);
      if (row == null) throw const NotFoundError('Turno no encontrado.');
      if (row.estado != 'abierto') {
        throw const ConflictError('El turno ya está cerrado.');
      }
      final summary = await _buildSummary(_dao.toShift(row));
      await (_database.update(
        _database.cashShifts,
      )..where((table) => table.id.equals(data.shiftId))).write(
        CashShiftsCompanion(
          estado: const Value('cerrado'),
          montoCierre: Value(data.countedCents),
          cerradoEn: Value(data.at),
        ),
      );
      final closed = TurnoCaja(
        id: row.id,
        abiertoPorUsuarioId: row.abiertoPorUsuarioId,
        responsableNombre: row.responsableNombre,
        estado: EstadoTurnoCaja.cerrado,
        montoApertura: row.montoApertura,
        montoCierre: data.countedCents,
        abiertoEn: row.abiertoEn,
        cerradoEn: data.at,
      );
      return CierreCaja(
        turno: closed,
        efectivoEsperado: summary.efectivoEsperado,
        efectivoContado: data.countedCents,
        diferencia: CashRules.difference(
          expectedCents: summary.efectivoEsperado,
          countedCents: data.countedCents,
        ),
        porMetodo: summary.porMetodo,
        tiempoCobrado: summary.tiempoCobrado,
        productosCobrados: summary.productosCobrados,
      );
    });
  }

  @override
  Future<ResumenCaja> summary(int shiftId) async {
    final row = await _dao.shiftById(shiftId);
    if (row == null) throw const NotFoundError('Turno no encontrado.');
    return _buildSummary(_dao.toShift(row));
  }

  Future<ResumenCaja> _buildSummary(TurnoCaja shift) async {
    final payments = await _dao.payments(shift.id);
    final movements = await _dao.movements(shift.id);
    final byMethod = {for (final method in MetodoPago.values) method: 0};
    var time = 0;
    var products = 0;
    for (final payment in payments) {
      final metodo = MetodoPago.fromDb(payment.metodo);
      byMethod[metodo] = byMethod[metodo]! + payment.monto;
      if (payment.cuentaId != null) time += payment.monto;
      if (payment.ventaId != null) products += payment.monto;
    }
    final expected = CashRules.expectedCash(
      openingCents: shift.montoApertura,
      deltas: movements.map(_dao.toMovement).map((row) => row.efectivoDelta),
    );
    return ResumenCaja(
      turno: shift,
      efectivoEsperado: expected,
      porMetodo: byMethod,
      tiempoCobrado: time,
      productosCobrados: products,
    );
  }

  @override
  Future<List<CuentaPendiente>> pendingAccounts() {
    return _dao.pendingAccounts();
  }

  @override
  Future<List<Pago>> payments(int shiftId) async {
    final rows = await _dao.payments(shiftId);
    return rows.map(_dao.toPayment).toList(growable: false);
  }

  @override
  Future<List<MovimientoCaja>> movements(int shiftId) async {
    final rows = await _dao.movements(shiftId);
    return rows.map(_dao.toMovement).toList(growable: false);
  }

  @override
  Future<Pago> registerPayment(RegisterPaymentData data) {
    return _database.transaction(() async {
      final shift = await _currentShiftOrThrow();
      if ((data.cuentaId == null) == (data.ventaId == null)) {
        throw const ValidationError(
          'El pago debe aplicar a una cuenta o a una venta.',
        );
      }
      CashRules.validateAmount(data.amountCents);

      if (data.cuentaId != null) {
        await _payAccount(shift, data);
      } else {
        await _paySale(shift, data);
      }

      final id = await _database
          .into(_database.payments)
          .insert(
            PaymentsCompanion.insert(
              turnoCajaId: shift.id,
              cuentaId: Value(data.cuentaId),
              ventaId: Value(data.ventaId),
              metodo: data.metodo.dbValue,
              monto: data.amountCents,
              referencia: Value(data.referencia),
              pagadoEn: data.at,
              creadoPorUsuarioId: data.userId,
            ),
          );
      if (data.metodo.afectaEfectivo) {
        await _insertMovement(
          shiftId: shift.id,
          type: TipoMovimientoCaja.ingreso,
          amountCents: data.amountCents,
          reason: data.cuentaId != null
              ? 'Pago de cuenta #${data.cuentaId}'
              : 'Pago de venta #${data.ventaId}',
          accountId: data.cuentaId,
          saleId: data.ventaId,
          userId: data.userId,
          at: data.at,
        );
      }
      final payment = await (_database.select(
        _database.payments,
      )..where((table) => table.id.equals(id))).getSingle();
      return _dao.toPayment(payment);
    });
  }

  Future<void> _payAccount(CashShift shift, RegisterPaymentData data) async {
    final id = data.cuentaId!;
    final row = await (_database.select(
      _database.accounts,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
    if (row == null) throw const NotFoundError('Cuenta no encontrada.');
    if (row.estado == 'anulada') {
      throw const ConflictError('La cuenta está anulada.');
    }
    if (row.estado == 'pagada') {
      throw const ConflictError('La cuenta ya está pagada.');
    }
    final paid = await _dao.paidForAccount(id);
    CashRules.validatePayment(
      amountCents: data.amountCents,
      saldo: row.montoTotal - paid,
    );
    if (paid + data.amountCents >= row.montoTotal) {
      await (_database.update(
        _database.accounts,
      )..where((table) => table.id.equals(id))).write(
        AccountsCompanion(
          estado: const Value('pagada'),
          turnoCajaId: Value(shift.id),
        ),
      );
    } else {
      await (_database.update(_database.accounts)
            ..where((table) => table.id.equals(id)))
          .write(AccountsCompanion(turnoCajaId: Value(shift.id)));
    }
  }

  Future<void> _paySale(CashShift shift, RegisterPaymentData data) async {
    final id = data.ventaId!;
    final row = await (_database.select(
      _database.sales,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
    if (row == null) throw const NotFoundError('Venta no encontrada.');
    if (row.estado == 'anulada') {
      throw const ConflictError('La venta está anulada.');
    }
    if (row.estado == 'pagada') {
      throw const ConflictError('La venta ya está pagada.');
    }
    final paid = await _dao.paidForSale(id);
    CashRules.validatePayment(
      amountCents: data.amountCents,
      saldo: row.montoTotal - paid,
    );
    if (paid + data.amountCents >= row.montoTotal) {
      await (_database.update(
        _database.sales,
      )..where((table) => table.id.equals(id))).write(
        SalesCompanion(
          estado: const Value('pagada'),
          turnoCajaId: Value(shift.id),
        ),
      );
    } else {
      await (_database.update(_database.sales)
            ..where((table) => table.id.equals(id)))
          .write(SalesCompanion(turnoCajaId: Value(shift.id)));
    }
  }

  @override
  Future<MovimientoCaja> registerMovement(RegisterMovementData data) {
    return _database.transaction(() async {
      final shift = await _currentShiftOrThrow();
      CashRules.validateAmount(data.amountCents);
      if (data.tipo == TipoMovimientoCaja.devolucion &&
          (data.cuentaId == null) == (data.ventaId == null)) {
        throw const ValidationError(
          'La devolución requiere una cuenta o una venta.',
        );
      }
      final id = await _insertMovement(
        shiftId: shift.id,
        type: data.tipo,
        amountCents: data.amountCents,
        reason: data.motivo,
        accountId: data.cuentaId,
        saleId: data.ventaId,
        userId: data.userId,
        at: data.at,
      );
      final row = await (_database.select(
        _database.cashMovements,
      )..where((table) => table.id.equals(id))).getSingle();
      return _dao.toMovement(row);
    });
  }

  Future<int> _insertMovement({
    required int shiftId,
    required TipoMovimientoCaja type,
    required int amountCents,
    required String reason,
    required int? accountId,
    required int? saleId,
    required int userId,
    required DateTime at,
  }) {
    return _database
        .into(_database.cashMovements)
        .insert(
          CashMovementsCompanion.insert(
            turnoCajaId: shiftId,
            tipo: type.dbValue,
            monto: amountCents,
            motivo: reason,
            cuentaId: Value(accountId),
            ventaId: Value(saleId),
            usuarioId: userId,
            creadoEn: Value(at),
          ),
        );
  }

  Future<CashShift> _currentShiftOrThrow() async {
    final shift = await _dao.currentShift();
    if (shift == null) {
      throw const ConflictError('Abre un turno de caja antes de cobrar.');
    }
    return shift;
  }
}
