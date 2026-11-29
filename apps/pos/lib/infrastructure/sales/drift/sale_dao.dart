import 'package:drift/drift.dart';
import 'package:pos/domain/sales/entities/detalle_venta.dart';
import 'package:pos/domain/sales/entities/estado_venta.dart';
import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/entities/venta_pendiente.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class SaleDao {
  const SaleDao(this._db);

  final AppDatabase _db;

  Future<Sale?> saleById(int id) {
    return (_db.select(
      _db.sales,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<List<SaleItem>> items(int saleId) {
    return (_db.select(_db.saleItems)
          ..where((table) => table.ventaId.equals(saleId))
          ..orderBy([(table) => OrderingTerm.asc(table.id)]))
        .get();
  }

  Future<List<Sale>> recent(int limit) {
    return (_db.select(_db.sales)
          ..orderBy([(table) => OrderingTerm.desc(table.id)])
          ..limit(limit))
        .get();
  }

  Future<List<VentaPendiente>> pending() async {
    final rows = await _db.customSelect('''
SELECT v.id AS venta_id,
       v.monto_total AS monto_total,
       v.creado_en AS creado_en,
       COALESCE((SELECT SUM(p.monto) FROM pagos p WHERE p.venta_id = v.id), 0) AS pagado
FROM ventas v
WHERE v.estado = 'pendiente'
ORDER BY v.creado_en ASC, v.id ASC
''').get();
    return rows
        .map(
          (row) => VentaPendiente(
            ventaId: row.read<int>('venta_id'),
            total: row.read<int>('monto_total'),
            pagado: row.read<int>('pagado'),
            creadoEn: DateTime.fromMillisecondsSinceEpoch(
              row.read<int>('creado_en') * 1000,
              isUtc: true,
            ),
          ),
        )
        .toList(growable: false);
  }

  Future<int> paidCash(int saleId) async {
    final rows =
        await (_db.select(_db.payments)..where(
              (table) =>
                  table.ventaId.equals(saleId) &
                  table.metodo.equals('efectivo'),
            ))
            .get();
    var total = 0;
    for (final payment in rows) {
      total += payment.monto;
    }
    return total;
  }

  DetalleVenta toItem(SaleItem row) {
    return DetalleVenta(
      id: row.id,
      ventaId: row.ventaId,
      productoId: row.productoId,
      nombreProducto: row.nombreProducto,
      cantidad: row.cantidad,
      precioUnitario: row.precioUnitario,
      subtotal: row.subtotal,
    );
  }

  Future<Venta> toSale(Sale row) async {
    final rows = await items(row.id);
    return Venta(
      id: row.id,
      turnoCajaId: row.turnoCajaId,
      montoTotal: row.montoTotal,
      estado: EstadoVenta.fromDb(row.estado),
      notas: row.notas,
      creadoPorUsuarioId: row.creadoPorUsuarioId,
      creadoEn: row.creadoEn,
      items: rows.map(toItem).toList(growable: false),
    );
  }
}
