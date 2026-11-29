import 'package:drift/drift.dart';
import 'package:pos/domain/catalog/entities/categoria_producto.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class CatalogDao {
  const CatalogDao(this._database);

  final AppDatabase _database;

  Future<List<Rate>> listRates() {
    final query = _database.select(_database.rates)
      ..orderBy([(table) => OrderingTerm.asc(table.nombre)]);
    return query.get();
  }

  Future<Rate?> rateById(int id) {
    final query = _database.select(_database.rates)
      ..where((table) => table.id.equals(id));
    return query.getSingleOrNull();
  }

  Future<int> createRate(TarifaDraft draft) {
    return _database
        .into(_database.rates)
        .insert(
          RatesCompanion.insert(
            nombre: draft.nombre,
            precioHora: draft.precioHora,
            activa: Value(draft.activa),
          ),
        );
  }

  Future<void> updateRate(int id, TarifaDraft draft) {
    final query = _database.update(_database.rates)
      ..where((table) => table.id.equals(id));
    return query.write(
      RatesCompanion(
        nombre: Value(draft.nombre),
        precioHora: Value(draft.precioHora),
        activa: Value(draft.activa),
        actualizadoEn: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<bool> rateNameExists(String nombre, {int? excludingId}) async {
    final query = _database.select(_database.rates)
      ..where((table) {
        final match = table.nombre.equals(nombre);
        if (excludingId == null) return match;
        return match & table.id.equals(excludingId).not();
      })
      ..limit(1);
    return (await query.get()).isNotEmpty;
  }

  Future<List<BilliardTable>> listTables() {
    final query = _database.select(_database.billiardTables)
      ..orderBy([(table) => OrderingTerm.asc(table.nombre)]);
    return query.get();
  }

  Future<BilliardTable?> tableById(int id) {
    final query = _database.select(_database.billiardTables)
      ..where((table) => table.id.equals(id));
    return query.getSingleOrNull();
  }

  Future<int> createTable(MesaDraft draft) {
    return _database
        .into(_database.billiardTables)
        .insert(
          BilliardTablesCompanion.insert(
            tarifaId: draft.tarifaId,
            nombre: draft.nombre,
            estado: Value(draft.estado.dbValue),
            activa: Value(draft.activa),
          ),
        );
  }

  Future<void> updateTable(int id, MesaDraft draft) {
    final query = _database.update(_database.billiardTables)
      ..where((table) => table.id.equals(id));
    return query.write(
      BilliardTablesCompanion(
        tarifaId: Value(draft.tarifaId),
        nombre: Value(draft.nombre),
        estado: Value(draft.estado.dbValue),
        activa: Value(draft.activa),
        actualizadoEn: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<bool> tableNameExists(String nombre, {int? excludingId}) async {
    final query = _database.select(_database.billiardTables)
      ..where((table) {
        final match = table.nombre.equals(nombre);
        if (excludingId == null) return match;
        return match & table.id.equals(excludingId).not();
      })
      ..limit(1);
    return (await query.get()).isNotEmpty;
  }

  Future<List<ProductCategory>> listCategories() {
    final query = _database.select(_database.productCategories)
      ..orderBy([(table) => OrderingTerm.asc(table.nombre)]);
    return query.get();
  }

  Future<ProductCategory?> categoryById(int id) {
    final query = _database.select(_database.productCategories)
      ..where((table) => table.id.equals(id));
    return query.getSingleOrNull();
  }

  Future<int> createCategory(String nombre) {
    return _database
        .into(_database.productCategories)
        .insert(ProductCategoriesCompanion.insert(nombre: nombre));
  }

  Future<void> updateCategory(int id, String nombre) {
    final query = _database.update(_database.productCategories)
      ..where((table) => table.id.equals(id));
    return query.write(ProductCategoriesCompanion(nombre: Value(nombre)));
  }

  Future<bool> categoryNameExists(String nombre, {int? excludingId}) async {
    final query = _database.select(_database.productCategories)
      ..where((table) {
        final match = table.nombre.equals(nombre);
        if (excludingId == null) return match;
        return match & table.id.equals(excludingId).not();
      })
      ..limit(1);
    return (await query.get()).isNotEmpty;
  }

  Future<List<Product>> listProducts() {
    final query = _database.select(_database.products)
      ..orderBy([(table) => OrderingTerm.asc(table.nombre)]);
    return query.get();
  }

  Future<Product?> productById(int id) {
    final query = _database.select(_database.products)
      ..where((table) => table.id.equals(id));
    return query.getSingleOrNull();
  }

  Future<int> createProduct(ProductoDraft draft) {
    return _database
        .into(_database.products)
        .insert(
          ProductsCompanion.insert(
            categoriaId: draft.categoriaId,
            nombre: draft.nombre,
            precio: draft.precio,
            stock: Value(draft.stock),
            esServicio: Value(draft.esServicio),
            activo: Value(draft.activo),
          ),
        );
  }

  Future<void> updateProduct(int id, ProductoDraft draft) {
    final query = _database.update(_database.products)
      ..where((table) => table.id.equals(id));
    return query.write(
      ProductsCompanion(
        categoriaId: Value(draft.categoriaId),
        nombre: Value(draft.nombre),
        precio: Value(draft.precio),
        stock: Value(draft.stock),
        esServicio: Value(draft.esServicio),
        activo: Value(draft.activo),
        actualizadoEn: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Tarifa tarifaToDomain(Rate row) => Tarifa(
    id: row.id,
    nombre: row.nombre,
    precioHora: row.precioHora,
    activa: row.activa,
    creadoEn: row.creadoEn,
    actualizadoEn: row.actualizadoEn,
  );

  Mesa mesaToDomain(BilliardTable row) => Mesa(
    id: row.id,
    tarifaId: row.tarifaId,
    nombre: row.nombre,
    estado: EstadoMesa.fromDb(row.estado),
    activa: row.activa,
    creadoEn: row.creadoEn,
    actualizadoEn: row.actualizadoEn,
  );

  CategoriaProducto categoriaToDomain(ProductCategory row) =>
      CategoriaProducto(id: row.id, nombre: row.nombre);

  Producto productoToDomain(Product row) => Producto(
    id: row.id,
    categoriaId: row.categoriaId,
    nombre: row.nombre,
    precio: row.precio,
    stock: row.stock,
    esServicio: row.esServicio,
    activo: row.activo,
    creadoEn: row.creadoEn,
    actualizadoEn: row.actualizadoEn,
  );
}
