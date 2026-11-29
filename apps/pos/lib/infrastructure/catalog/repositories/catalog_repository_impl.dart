import 'package:pos/domain/catalog/entities/categoria_producto.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/infrastructure/catalog/drift/catalog_dao.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl(this._dao);

  final CatalogDao _dao;

  @override
  Future<List<Tarifa>> listTarifas() async {
    final rows = await _dao.listRates();
    return rows.map(_dao.tarifaToDomain).toList(growable: false);
  }

  @override
  Future<Tarifa?> tarifaById(int id) async {
    final row = await _dao.rateById(id);
    return row == null ? null : _dao.tarifaToDomain(row);
  }

  @override
  Future<int> createTarifa(TarifaDraft tarifa) => _dao.createRate(tarifa);

  @override
  Future<void> updateTarifa(int id, TarifaDraft tarifa) {
    return _dao.updateRate(id, tarifa);
  }

  @override
  Future<bool> tarifaNombreExists(String nombre, {int? excludingId}) {
    return _dao.rateNameExists(nombre, excludingId: excludingId);
  }

  @override
  Future<List<Mesa>> listMesas() async {
    final rows = await _dao.listTables();
    return rows.map(_dao.mesaToDomain).toList(growable: false);
  }

  @override
  Future<Mesa?> mesaById(int id) async {
    final row = await _dao.tableById(id);
    return row == null ? null : _dao.mesaToDomain(row);
  }

  @override
  Future<int> createMesa(MesaDraft mesa) => _dao.createTable(mesa);

  @override
  Future<void> updateMesa(int id, MesaDraft mesa) => _dao.updateTable(id, mesa);

  @override
  Future<bool> mesaNombreExists(String nombre, {int? excludingId}) {
    return _dao.tableNameExists(nombre, excludingId: excludingId);
  }

  @override
  Future<List<CategoriaProducto>> listCategorias() async {
    final rows = await _dao.listCategories();
    return rows.map(_dao.categoriaToDomain).toList(growable: false);
  }

  @override
  Future<CategoriaProducto?> categoriaById(int id) async {
    final row = await _dao.categoryById(id);
    return row == null ? null : _dao.categoriaToDomain(row);
  }

  @override
  Future<int> createCategoria(String nombre) => _dao.createCategory(nombre);

  @override
  Future<void> updateCategoria(int id, String nombre) {
    return _dao.updateCategory(id, nombre);
  }

  @override
  Future<bool> categoriaNombreExists(String nombre, {int? excludingId}) {
    return _dao.categoryNameExists(nombre, excludingId: excludingId);
  }

  @override
  Future<List<Producto>> listProductos() async {
    final rows = await _dao.listProducts();
    return rows.map(_dao.productoToDomain).toList(growable: false);
  }

  @override
  Future<Producto?> productoById(int id) async {
    final row = await _dao.productById(id);
    return row == null ? null : _dao.productoToDomain(row);
  }

  @override
  Future<int> createProducto(ProductoDraft producto) {
    return _dao.createProduct(producto);
  }

  @override
  Future<void> updateProducto(int id, ProductoDraft producto) {
    return _dao.updateProduct(id, producto);
  }
}
