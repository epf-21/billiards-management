import 'package:drift/drift.dart';
import 'package:pos/infrastructure/database/tables/access_tables.dart';
import 'package:pos/infrastructure/database/tables/cash_tables.dart';
import 'package:pos/infrastructure/database/tables/catalog_tables.dart';

class Sales extends Table {
  @override
  String get tableName => 'ventas';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get turnoCajaId =>
      integer().named('turno_caja_id').nullable().references(CashShifts, #id)();
  IntColumn get montoTotal => integer().named('monto_total')();
  TextColumn get estado => text().withDefault(const Constant('pendiente'))();
  TextColumn get notas => text().nullable()();
  @ReferenceName('voidedSales')
  IntColumn get anuladaPorUsuarioId => integer()
      .named('anulada_por_usuario_id')
      .nullable()
      .references(Users, #id)();
  TextColumn get motivoAnulacion =>
      text().named('motivo_anulacion').nullable()();
  DateTimeColumn get anuladaEn => dateTime().named('anulada_en').nullable()();
  @ReferenceName('createdSales')
  IntColumn get creadoPorUsuarioId =>
      integer().named('creado_por_usuario_id').references(Users, #id)();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}

class SaleItems extends Table {
  @override
  String get tableName => 'detalle_ventas';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get ventaId => integer().named('venta_id').references(Sales, #id)();
  IntColumn get productoId =>
      integer().named('producto_id').references(Products, #id)();
  TextColumn get nombreProducto => text().named('nombre_producto')();
  IntColumn get cantidad => integer()();
  IntColumn get precioUnitario => integer().named('precio_unitario')();
  IntColumn get subtotal => integer()();
}

class Payments extends Table {
  @override
  String get tableName => 'pagos';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get turnoCajaId =>
      integer().named('turno_caja_id').references(CashShifts, #id)();
  IntColumn get cuentaId =>
      integer().named('cuenta_id').nullable().references(Accounts, #id)();
  IntColumn get ventaId =>
      integer().named('venta_id').nullable().references(Sales, #id)();
  TextColumn get metodo => text()();
  IntColumn get monto => integer()();
  TextColumn get referencia => text().nullable()();
  DateTimeColumn get pagadoEn => dateTime().named('pagado_en')();
  @ReferenceName('createdSales')
  IntColumn get creadoPorUsuarioId =>
      integer().named('creado_por_usuario_id').references(Users, #id)();
}

class CashMovements extends Table {
  @override
  String get tableName => 'movimientos_caja';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get turnoCajaId =>
      integer().named('turno_caja_id').references(CashShifts, #id)();
  TextColumn get tipo => text()();
  IntColumn get monto => integer()();
  TextColumn get motivo => text()();
  IntColumn get cuentaId =>
      integer().named('cuenta_id').nullable().references(Accounts, #id)();
  IntColumn get ventaId =>
      integer().named('venta_id').nullable().references(Sales, #id)();
  IntColumn get usuarioId =>
      integer().named('usuario_id').references(Users, #id)();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}
