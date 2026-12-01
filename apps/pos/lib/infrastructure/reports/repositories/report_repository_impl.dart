import 'package:drift/drift.dart';
import 'package:pos/domain/reports/entities/report_close.dart';
import 'package:pos/domain/reports/entities/report_filter.dart';
import 'package:pos/domain/reports/entities/report_sale.dart';
import 'package:pos/domain/reports/entities/report_shift.dart';
import 'package:pos/domain/reports/entities/report_summary.dart';
import 'package:pos/domain/reports/repositories/report_repository.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class ReportRepositoryImpl implements ReportRepository {
  const ReportRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<List<ReportShift>> shifts(ReportFilter filter) async {
    final from = _seconds(filter.fromUtc);
    final to = _seconds(filter.toUtc);
    final userClause = filter.userId == null
        ? ''
        : 'AND t.abierto_por_usuario_id = ?';
    final variables = <Variable<Object>>[
      Variable.withInt(to),
      Variable.withInt(from),
      if (filter.userId != null) Variable.withInt(filter.userId!),
    ];
    final rows = await _database.customSelect('''
SELECT t.id, t.abierto_por_usuario_id, u.nombre AS usuario,
       t.estado, t.monto_apertura, t.monto_cierre,
       t.abierto_en, t.cerrado_en
FROM turnos_caja t
JOIN usuarios u ON u.id = t.abierto_por_usuario_id
WHERE t.abierto_en <= ?
  AND (t.cerrado_en IS NULL OR t.cerrado_en >= ?)
$userClause
ORDER BY t.abierto_en DESC, t.id DESC
''', variables: variables).get();
    return rows
        .map(
          (row) => ReportShift(
            id: row.read<int>('id'),
            userId: row.read<int>('abierto_por_usuario_id'),
            userName: row.read<String>('usuario'),
            state: row.read<String>('estado'),
            openingCents: row.read<int>('monto_apertura'),
            closingCents: row.read<int?>('monto_cierre'),
            openedAt: _date(row.read<int>('abierto_en')),
            closedAt: _dateOrNull(row.read<int?>('cerrado_en')),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<ReportSummary> summary(ReportFilter filter) async {
    final scope = _paymentScope(filter);
    final totals = await _database.customSelect('''
SELECT COALESCE(SUM(p.monto), 0) AS total,
       COALESCE(SUM(CASE WHEN p.cuenta_id IS NOT NULL THEN p.monto ELSE 0 END), 0) AS tiempo,
       COALESCE(SUM(CASE WHEN p.venta_id IS NOT NULL THEN p.monto ELSE 0 END), 0) AS productos,
       COALESCE(SUM(CASE WHEN p.metodo = 'efectivo' THEN p.monto ELSE 0 END), 0) AS efectivo,
       COALESCE(SUM(CASE WHEN p.metodo = 'qr' THEN p.monto ELSE 0 END), 0) AS qr,
       COALESCE(SUM(CASE WHEN p.metodo = 'transferencia' THEN p.monto ELSE 0 END), 0) AS transferencia,
       COUNT(DISTINCT CASE
         WHEN p.cuenta_id IS NOT NULL THEN 'c' || p.cuenta_id
         WHEN p.venta_id IS NOT NULL THEN 'v' || p.venta_id
       END) AS tickets
FROM pagos p
WHERE ${scope.sql}
''', variables: scope.variables).getSingle();

    final discounts = await _database.customSelect('''
SELECT COALESCE(SUM(d.monto), 0) AS total
FROM descuentos_cuenta d
WHERE EXISTS (
  SELECT 1 FROM pagos p
  WHERE p.cuenta_id = d.cuenta_id AND ${scope.sql}
)
''', variables: scope.variables).getSingle();

    final hourRows = await _database.customSelect('''
SELECT CAST(strftime('%H', p.pagado_en, 'unixepoch') AS INTEGER) AS hora,
       SUM(p.monto) AS monto
FROM pagos p
WHERE ${scope.sql}
GROUP BY hora
ORDER BY hora
''', variables: scope.variables).get();

    final productRows = await _database.customSelect('''
SELECT d.nombre_producto AS nombre,
       SUM(d.cantidad) AS cantidad,
       SUM(d.subtotal) AS monto
FROM detalle_ventas d
WHERE EXISTS (
  SELECT 1 FROM pagos p
  WHERE p.venta_id = d.venta_id AND ${scope.sql}
)
GROUP BY d.nombre_producto
ORDER BY cantidad DESC, monto DESC
LIMIT 8
''', variables: scope.variables).get();

    return ReportSummary(
      totalCents: totals.read<int>('total'),
      timeCents: totals.read<int>('tiempo'),
      productCents: totals.read<int>('productos'),
      discountsCents: discounts.read<int>('total'),
      cashCents: totals.read<int>('efectivo'),
      qrCents: totals.read<int>('qr'),
      transferCents: totals.read<int>('transferencia'),
      ticketsCount: totals.read<int>('tickets'),
      hours: hourRows
          .map(
            (row) => ReportHour(
              hour: row.read<int>('hora'),
              amountCents: row.read<int>('monto'),
            ),
          )
          .toList(growable: false),
      products: productRows
          .map(
            (row) => ReportProduct(
              name: row.read<String>('nombre'),
              quantity: row.read<int>('cantidad'),
              amountCents: row.read<int>('monto'),
            ),
          )
          .toList(growable: false),
    );
  }

  @override
  Future<ReportClose?> close(int shiftId, {int? userId}) async {
    final row = await (_database.select(
      _database.cashShifts,
    )..where((table) => table.id.equals(shiftId))).getSingleOrNull();
    if (row == null) return null;
    if (userId != null && row.abiertoPorUsuarioId != userId) return null;
    final userRow =
        await (_database.select(_database.users)
              ..where((table) => table.id.equals(row.abiertoPorUsuarioId)))
            .getSingleOrNull();
    final shift = ReportShift(
      id: row.id,
      userId: row.abiertoPorUsuarioId,
      userName: userRow?.nombre ?? 'Sin usuario',
      state: row.estado,
      openingCents: row.montoApertura,
      closingCents: row.montoCierre,
      openedAt: row.abiertoEn,
      closedAt: row.cerradoEn,
    );

    final totals = await _database
        .customSelect(
          '''
SELECT COALESCE(SUM(p.monto), 0) AS total,
       COALESCE(SUM(CASE WHEN p.cuenta_id IS NOT NULL THEN p.monto ELSE 0 END), 0) AS tiempo,
       COALESCE(SUM(CASE WHEN p.venta_id IS NOT NULL THEN p.monto ELSE 0 END), 0) AS productos,
       COALESCE(SUM(CASE WHEN p.metodo = 'efectivo' THEN p.monto ELSE 0 END), 0) AS efectivo,
       COALESCE(SUM(CASE WHEN p.metodo = 'qr' THEN p.monto ELSE 0 END), 0) AS qr,
       COALESCE(SUM(CASE WHEN p.metodo = 'transferencia' THEN p.monto ELSE 0 END), 0) AS transferencia
FROM pagos p
WHERE p.turno_caja_id = ?
''',
          variables: [Variable.withInt(shiftId)],
        )
        .getSingle();

    final movementRows = await _database
        .customSelect(
          '''
SELECT tipo, COALESCE(SUM(monto), 0) AS total
FROM movimientos_caja
WHERE turno_caja_id = ?
GROUP BY tipo
''',
          variables: [Variable.withInt(shiftId)],
        )
        .get();
    var income = 0;
    var withdrawal = 0;
    var expense = 0;
    var refund = 0;
    for (final movement in movementRows) {
      final type = movement.read<String>('tipo');
      final amount = movement.read<int>('total');
      if (type == 'ingreso') income = amount;
      if (type == 'retiro') withdrawal = amount;
      if (type == 'gasto') expense = amount;
      if (type == 'devolucion') refund = amount;
    }
    final expected =
        shift.openingCents + income - withdrawal - expense - refund;
    final counted = shift.closingCents;
    return ReportClose(
      shift: shift,
      openingCents: shift.openingCents,
      incomeCents: income,
      withdrawalCents: withdrawal,
      expenseCents: expense,
      refundCents: refund,
      expectedCents: expected,
      countedCents: counted,
      differenceCents: counted == null ? null : counted - expected,
      cashCents: totals.read<int>('efectivo'),
      qrCents: totals.read<int>('qr'),
      transferCents: totals.read<int>('transferencia'),
      timeCents: totals.read<int>('tiempo'),
      productCents: totals.read<int>('productos'),
    );
  }

  @override
  Future<List<ReportSale>> sales(ReportFilter filter) async {
    final scope = _paymentScope(filter);
    final rows = await _database.customSelect('''
SELECT v.id, v.monto_total, v.estado, v.creado_en, u.nombre AS cajero
FROM ventas v
JOIN usuarios u ON u.id = v.creado_por_usuario_id
WHERE EXISTS (
  SELECT 1 FROM pagos p
  WHERE p.venta_id = v.id AND ${scope.sql}
)
ORDER BY v.creado_en DESC, v.id DESC
''', variables: scope.variables).get();
    final sales = <ReportSale>[];
    for (final row in rows) {
      final saleId = row.read<int>('id');
      final itemRows =
          await (_database.select(_database.saleItems)
                ..where((table) => table.ventaId.equals(saleId))
                ..orderBy([(table) => OrderingTerm.asc(table.id)]))
              .get();
      sales.add(
        ReportSale(
          id: saleId,
          totalCents: row.read<int>('monto_total'),
          status: row.read<String>('estado'),
          cashier: row.read<String>('cajero'),
          createdAt: _date(row.read<int>('creado_en')),
          items: itemRows
              .map(
                (item) => ReportSaleItem(
                  name: item.nombreProducto,
                  quantity: item.cantidad,
                  unitPriceCents: item.precioUnitario,
                  subtotalCents: item.subtotal,
                ),
              )
              .toList(growable: false),
        ),
      );
    }
    return sales;
  }

  _Scope _paymentScope(ReportFilter filter) {
    final conditions = <String>['p.pagado_en >= ?', 'p.pagado_en <= ?'];
    final variables = <Variable<Object>>[
      Variable.withInt(_seconds(filter.fromUtc)),
      Variable.withInt(_seconds(filter.toUtc)),
    ];
    if (filter.shiftId != null) {
      conditions.add('p.turno_caja_id = ?');
      variables.add(Variable.withInt(filter.shiftId!));
    }
    if (filter.userId != null) {
      conditions.add(
        'p.turno_caja_id IN (SELECT id FROM turnos_caja WHERE abierto_por_usuario_id = ?)',
      );
      variables.add(Variable.withInt(filter.userId!));
    }
    return _Scope(conditions.join(' AND '), variables);
  }

  int _seconds(DateTime value) => value.millisecondsSinceEpoch ~/ 1000;
  DateTime _date(int seconds) =>
      DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true);
  DateTime? _dateOrNull(int? seconds) =>
      seconds == null ? null : _date(seconds);
}

class _Scope {
  const _Scope(this.sql, this.variables);

  final String sql;
  final List<Variable<Object>> variables;
}
