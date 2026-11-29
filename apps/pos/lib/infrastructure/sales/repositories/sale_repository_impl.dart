import 'package:drift/drift.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/entities/venta_pendiente.dart';
import 'package:pos/domain/sales/repositories/sale_repository.dart';
import 'package:pos/domain/sales/rules/sale_rules.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/sales/drift/sale_dao.dart';

class SaleRepositoryImpl implements SaleRepository {
  SaleRepositoryImpl(this._database) : _dao = SaleDao(_database);

  final AppDatabase _database;
  final SaleDao _dao;

  @override
  Future<Venta> create(CreateSaleData data) {
    final grouped = <int, int>{};
    for (final line in data.lines) {
      grouped[line.productoId] =
          (grouped[line.productoId] ?? 0) + line.cantidad;
    }
    SaleRules.validateLines(grouped.values);

    return _database.transaction(() async {
      final products = <int, Product>{};
      final subtotals = <String, int>{};
      for (final entry in grouped.entries) {
        final product = await (_database.select(
          _database.products,
        )..where((table) => table.id.equals(entry.key))).getSingleOrNull();
        if (product == null) {
          throw const NotFoundError('Producto no encontrado.');
        }
        if (!product.activo) {
          throw const ConflictError('El producto está inactivo.');
        }
        if (!product.esServicio && product.stock < entry.value) {
          throw ConflictError('Stock insuficiente para ${product.nombre}.');
        }
        products[product.id] = product;
        subtotals[product.nombre] = SaleRules.subtotal(
          quantity: entry.value,
          unitPrice: product.precio,
        );
      }
      final total = SaleRules.total(subtotals.values);
      final saleId = await _database
          .into(_database.sales)
          .insert(
            SalesCompanion.insert(
              montoTotal: total,
              notas: Value(data.notes),
              creadoPorUsuarioId: data.userId,
              creadoEn: Value(data.at),
            ),
          );

      for (final entry in grouped.entries) {
        final product = products[entry.key]!;
        final subtotal = SaleRules.subtotal(
          quantity: entry.value,
          unitPrice: product.precio,
        );
        final itemId = await _database
            .into(_database.saleItems)
            .insert(
              SaleItemsCompanion.insert(
                ventaId: saleId,
                productoId: product.id,
                nombreProducto: product.nombre,
                cantidad: entry.value,
                precioUnitario: product.precio,
                subtotal: subtotal,
              ),
            );
        if (!product.esServicio) {
          await _database
              .into(_database.inventoryMovements)
              .insert(
                InventoryMovementsCompanion.insert(
                  productoId: product.id,
                  tipo: 'venta',
                  cantidad: -entry.value,
                  detalleVentaId: Value(itemId),
                  motivo: Value('Venta #$saleId'),
                  usuarioId: data.userId,
                  creadoEn: Value(data.at),
                ),
              );
          await (_database.update(
            _database.products,
          )..where((table) => table.id.equals(product.id))).write(
            ProductsCompanion(
              stock: Value(product.stock - entry.value),
              actualizadoEn: Value(data.at),
            ),
          );
        }
      }

      final row = await _dao.saleById(saleId);
      if (row == null) throw const NotFoundError('Venta no encontrada.');
      return _dao.toSale(row);
    });
  }

  @override
  Future<Venta> cancel(CancelSaleData data) {
    return _database.transaction(() async {
      final row = await _dao.saleById(data.saleId);
      if (row == null) throw const NotFoundError('Venta no encontrada.');
      if (row.estado == 'anulada') {
        throw const ConflictError('La venta ya está anulada.');
      }
      if (data.reason.trim().isEmpty) {
        throw const ValidationError('Indica el motivo de anulación.');
      }
      final items = await _dao.items(data.saleId);
      for (final item in items) {
        final product =
            await (_database.select(_database.products)
                  ..where((table) => table.id.equals(item.productoId)))
                .getSingleOrNull();
        if (product == null || product.esServicio) continue;
        await _database
            .into(_database.inventoryMovements)
            .insert(
              InventoryMovementsCompanion.insert(
                productoId: product.id,
                tipo: 'devolucion',
                cantidad: item.cantidad,
                detalleVentaId: Value(item.id),
                motivo: Value('Anulación venta #${data.saleId}'),
                usuarioId: data.userId,
                creadoEn: Value(data.at),
              ),
            );
        await (_database.update(
          _database.products,
        )..where((table) => table.id.equals(product.id))).write(
          ProductsCompanion(
            stock: Value(product.stock + item.cantidad),
            actualizadoEn: Value(data.at),
          ),
        );
      }

      if (row.estado == 'pagada' && row.turnoCajaId != null) {
        final cash = await _dao.paidCash(data.saleId);
        if (cash > 0) {
          await _database
              .into(_database.cashMovements)
              .insert(
                CashMovementsCompanion.insert(
                  turnoCajaId: row.turnoCajaId!,
                  tipo: 'devolucion',
                  monto: cash,
                  motivo: 'Anulación venta #${data.saleId}',
                  ventaId: Value(data.saleId),
                  usuarioId: data.userId,
                  creadoEn: Value(data.at),
                ),
              );
        }
      }

      await (_database.update(
        _database.sales,
      )..where((table) => table.id.equals(data.saleId))).write(
        SalesCompanion(
          estado: const Value('anulada'),
          anuladaPorUsuarioId: Value(data.userId),
          motivoAnulacion: Value(data.reason.trim()),
          anuladaEn: Value(data.at),
        ),
      );
      final updated = await _dao.saleById(data.saleId);
      if (updated == null) throw const NotFoundError('Venta no encontrada.');
      return _dao.toSale(updated);
    });
  }

  @override
  Future<Venta?> detail(int saleId) async {
    final row = await _dao.saleById(saleId);
    return row == null ? null : _dao.toSale(row);
  }

  @override
  Future<List<Venta>> recent({int limit = 20}) async {
    final rows = await _dao.recent(limit);
    return Future.wait(rows.map(_dao.toSale));
  }

  @override
  Future<List<VentaPendiente>> pending() {
    return _dao.pending();
  }
}
