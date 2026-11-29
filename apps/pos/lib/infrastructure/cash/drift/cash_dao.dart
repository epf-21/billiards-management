import 'package:drift/drift.dart';
import 'package:pos/domain/cash/entities/cuenta_pendiente.dart';
import 'package:pos/domain/cash/entities/estado_turno_caja.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class CashDao {
  const CashDao(this._db);

  final AppDatabase _db;

  Future<CashShift?> currentShift() {
    return (_db.select(_db.cashShifts)
          ..where((table) => table.estado.equals('abierto'))
          ..orderBy([(table) => OrderingTerm.desc(table.id)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<CashShift?> shiftById(int id) {
    return (_db.select(
      _db.cashShifts,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<List<Payment>> payments(int shiftId) {
    return (_db.select(_db.payments)
          ..where((table) => table.turnoCajaId.equals(shiftId))
          ..orderBy([
            (table) => OrderingTerm.desc(table.pagadoEn),
            (table) => OrderingTerm.desc(table.id),
          ]))
        .get();
  }

  Future<List<CashMovement>> movements(int shiftId) {
    return (_db.select(_db.cashMovements)
          ..where((table) => table.turnoCajaId.equals(shiftId))
          ..orderBy([
            (table) => OrderingTerm.desc(table.creadoEn),
            (table) => OrderingTerm.desc(table.id),
          ]))
        .get();
  }

  Future<int> paidForAccount(int accountId) async {
    final rows = await (_db.select(
      _db.payments,
    )..where((table) => table.cuentaId.equals(accountId))).get();
    var total = 0;
    for (final payment in rows) {
      total += payment.monto;
    }
    return total;
  }

  Future<int> paidForSale(int saleId) async {
    final rows = await (_db.select(
      _db.payments,
    )..where((table) => table.ventaId.equals(saleId))).get();
    var total = 0;
    for (final payment in rows) {
      total += payment.monto;
    }
    return total;
  }

  Future<List<CuentaPendiente>> pendingAccounts() async {
    final rows = await _db.customSelect('''
SELECT c.id AS cuenta_id,
       c.sesion_juego_id AS sesion_juego_id,
       c.monto_total AS monto_total,
       m.nombre AS mesa_nombre,
       COALESCE((SELECT SUM(p.monto) FROM pagos p WHERE p.cuenta_id = c.id), 0) AS pagado
FROM cuentas c
JOIN sesiones_juego s ON s.id = c.sesion_juego_id
JOIN mesas m ON m.id = s.mesa_id
WHERE c.estado = 'pendiente'
ORDER BY c.creado_en DESC, c.id DESC
''').get();
    return rows
        .map(
          (row) => CuentaPendiente(
            cuentaId: row.read<int>('cuenta_id'),
            sesionJuegoId: row.read<int>('sesion_juego_id'),
            mesaNombre: row.read<String>('mesa_nombre'),
            total: row.read<int>('monto_total'),
            pagado: row.read<int>('pagado'),
          ),
        )
        .toList(growable: false);
  }

  TurnoCaja toShift(CashShift row) {
    return TurnoCaja(
      id: row.id,
      abiertoPorUsuarioId: row.abiertoPorUsuarioId,
      responsableNombre: row.responsableNombre,
      estado: EstadoTurnoCaja.fromDb(row.estado),
      montoApertura: row.montoApertura,
      montoCierre: row.montoCierre,
      abiertoEn: row.abiertoEn,
      cerradoEn: row.cerradoEn,
    );
  }

  Pago toPayment(Payment row) {
    return Pago(
      id: row.id,
      turnoCajaId: row.turnoCajaId,
      cuentaId: row.cuentaId,
      ventaId: row.ventaId,
      metodo: MetodoPago.fromDb(row.metodo),
      monto: row.monto,
      referencia: row.referencia,
      pagadoEn: row.pagadoEn,
      creadoPorUsuarioId: row.creadoPorUsuarioId,
    );
  }

  MovimientoCaja toMovement(CashMovement row) {
    return MovimientoCaja(
      id: row.id,
      turnoCajaId: row.turnoCajaId,
      tipo: TipoMovimientoCaja.fromDb(row.tipo),
      monto: row.monto,
      motivo: row.motivo,
      cuentaId: row.cuentaId,
      ventaId: row.ventaId,
      usuarioId: row.usuarioId,
      creadoEn: row.creadoEn,
    );
  }
}
