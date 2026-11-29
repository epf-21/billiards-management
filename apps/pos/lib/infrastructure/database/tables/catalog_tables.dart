import 'package:drift/drift.dart';

class ProductCategories extends Table {
  @override
  String get tableName => 'categorias_producto';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
}

class Products extends Table {
  @override
  String get tableName => 'productos';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoriaId =>
      integer().named('categoria_id').references(ProductCategories, #id)();
  TextColumn get nombre => text()();
  IntColumn get precio => integer()();
  IntColumn get stock => integer().withDefault(const Constant(0))();
  BoolColumn get esServicio =>
      boolean().named('es_servicio').withDefault(const Constant(false))();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get actualizadoEn => dateTime()
      .named('actualizado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}

class Rates extends Table {
  @override
  String get tableName => 'tarifas';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  IntColumn get precioHora => integer().named('precio_hora')();
  BoolColumn get activa => boolean().withDefault(const Constant(true))();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get actualizadoEn => dateTime()
      .named('actualizado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}

class BilliardTables extends Table {
  @override
  String get tableName => 'mesas';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get tarifaId =>
      integer().named('tarifa_id').references(Rates, #id)();
  TextColumn get nombre => text()();
  TextColumn get estado => text().withDefault(const Constant('libre'))();
  BoolColumn get activa => boolean().withDefault(const Constant(true))();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get actualizadoEn => dateTime()
      .named('actualizado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}
