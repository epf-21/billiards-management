import 'package:drift/drift.dart';
import 'package:pos/infrastructure/database/tables/access_tables.dart';
import 'package:pos/infrastructure/database/tables/catalog_tables.dart';
import 'package:pos/infrastructure/database/tables/sales_tables.dart';

class InventoryMovements extends Table {
  @override
  String get tableName => 'movimientos_inventario';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get productoId =>
      integer().named('producto_id').references(Products, #id)();
  TextColumn get tipo => text()();
  IntColumn get cantidad => integer()();
  IntColumn get detalleVentaId => integer()
      .named('detalle_venta_id')
      .nullable()
      .references(SaleItems, #id)();
  TextColumn get motivo => text().nullable()();
  IntColumn get usuarioId =>
      integer().named('usuario_id').references(Users, #id)();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}
