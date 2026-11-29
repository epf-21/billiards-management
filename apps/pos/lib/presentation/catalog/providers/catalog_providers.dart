import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/catalog/usecases/actualizar_categoria.dart';
import 'package:pos/application/catalog/usecases/actualizar_mesa.dart';
import 'package:pos/application/catalog/usecases/actualizar_producto.dart';
import 'package:pos/application/catalog/usecases/actualizar_tarifa.dart';
import 'package:pos/application/catalog/usecases/crear_categoria.dart';
import 'package:pos/application/catalog/usecases/crear_mesa.dart';
import 'package:pos/application/catalog/usecases/crear_producto.dart';
import 'package:pos/application/catalog/usecases/crear_tarifa.dart';
import 'package:pos/application/catalog/usecases/listar_categorias.dart';
import 'package:pos/application/catalog/usecases/listar_mesas.dart';
import 'package:pos/application/catalog/usecases/listar_productos.dart';
import 'package:pos/application/catalog/usecases/listar_tarifas.dart';
import 'package:pos/domain/catalog/entities/categoria_producto.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/infrastructure/catalog/drift/catalog_dao.dart';
import 'package:pos/infrastructure/catalog/repositories/catalog_repository_impl.dart';
import 'package:pos/infrastructure/database/database_providers.dart';

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  final database = ref.watch(databaseProvider).requireValue;
  return CatalogRepositoryImpl(CatalogDao(database));
});

final ratesProvider = FutureProvider<List<Tarifa>>((ref) {
  return ListarTarifas(ref.watch(catalogRepositoryProvider))();
});

final categoriesProvider = FutureProvider<List<CategoriaProducto>>((ref) {
  return ListarCategorias(ref.watch(catalogRepositoryProvider))();
});

final productsProvider = FutureProvider<List<Producto>>((ref) {
  return ListarProductos(ref.watch(catalogRepositoryProvider))();
});

final tablesProvider = FutureProvider<List<Mesa>>((ref) {
  return ListarMesas(ref.watch(catalogRepositoryProvider))();
});

final createRateProvider = Provider<CrearTarifa>((ref) {
  return CrearTarifa(ref.watch(catalogRepositoryProvider));
});

final updateRateProvider = Provider<ActualizarTarifa>((ref) {
  return ActualizarTarifa(ref.watch(catalogRepositoryProvider));
});

final createCategoryProvider = Provider<CrearCategoria>((ref) {
  return CrearCategoria(ref.watch(catalogRepositoryProvider));
});

final updateCategoryProvider = Provider<ActualizarCategoria>((ref) {
  return ActualizarCategoria(ref.watch(catalogRepositoryProvider));
});

final createProductProvider = Provider<CrearProducto>((ref) {
  return CrearProducto(ref.watch(catalogRepositoryProvider));
});

final updateProductProvider = Provider<ActualizarProducto>((ref) {
  return ActualizarProducto(ref.watch(catalogRepositoryProvider));
});

final createTableProvider = Provider<CrearMesa>((ref) {
  return CrearMesa(ref.watch(catalogRepositoryProvider));
});

final updateTableProvider = Provider<ActualizarMesa>((ref) {
  return ActualizarMesa(ref.watch(catalogRepositoryProvider));
});
