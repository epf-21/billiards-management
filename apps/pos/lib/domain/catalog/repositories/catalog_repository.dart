import 'package:pos/domain/catalog/entities/categoria_producto.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';

abstract interface class CatalogRepository {
  Future<List<Tarifa>> listTarifas();
  Future<Tarifa?> tarifaById(int id);
  Future<int> createTarifa(TarifaDraft tarifa);
  Future<void> updateTarifa(int id, TarifaDraft tarifa);
  Future<bool> tarifaNombreExists(String nombre, {int? excludingId});

  Future<List<Mesa>> listMesas();
  Future<Mesa?> mesaById(int id);
  Future<int> createMesa(MesaDraft mesa);
  Future<void> updateMesa(int id, MesaDraft mesa);
  Future<bool> mesaNombreExists(String nombre, {int? excludingId});

  Future<List<CategoriaProducto>> listCategorias();
  Future<CategoriaProducto?> categoriaById(int id);
  Future<int> createCategoria(String nombre);
  Future<void> updateCategoria(int id, String nombre);
  Future<bool> categoriaNombreExists(String nombre, {int? excludingId});

  Future<List<Producto>> listProductos();
  Future<Producto?> productoById(int id);
  Future<int> createProducto(ProductoDraft producto);
  Future<void> updateProducto(int id, ProductoDraft producto);
}
