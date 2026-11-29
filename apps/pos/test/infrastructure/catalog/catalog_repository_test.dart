import 'package:flutter_test/flutter_test.dart';
import 'package:pos/application/catalog/usecases/actualizar_producto.dart';
import 'package:pos/application/catalog/usecases/crear_categoria.dart';
import 'package:pos/application/catalog/usecases/crear_mesa.dart';
import 'package:pos/application/catalog/usecases/crear_producto.dart';
import 'package:pos/application/catalog/usecases/crear_tarifa.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/infrastructure/catalog/drift/catalog_dao.dart';
import 'package:pos/infrastructure/catalog/repositories/catalog_repository_impl.dart';
import 'package:pos/infrastructure/database/app_database.dart';

void main() {
  late AppDatabase database;
  late CatalogRepositoryImpl repository;

  setUp(() {
    database = AppDatabase.inMemory();
    repository = CatalogRepositoryImpl(CatalogDao(database));
  });

  tearDown(() => database.close());

  test('creates rate, category, product and table', () async {
    final rateId = await CrearTarifa(repository)(
      const TarifaDraft(
        nombre: 'Mesa estándar',
        precioHora: 1500,
        activa: true,
      ),
    );
    final categoryId = await CrearCategoria(repository)('Bebidas');
    final productId = await CrearProducto(repository)(
      ProductoDraft(
        categoriaId: categoryId,
        nombre: 'Coca-Cola',
        precio: 300,
        stock: 10,
        esServicio: false,
        activo: true,
      ),
    );
    final tableId = await CrearMesa(repository)(
      MesaDraft(
        tarifaId: rateId,
        nombre: 'Mesa 01',
        estado: EstadoMesa.libre,
        activa: true,
      ),
    );

    expect((await repository.listTarifas()).single.precioHora, 1500);
    expect((await repository.listCategorias()).single.nombre, 'Bebidas');
    expect((await repository.listProductos()).single.nombre, 'Coca-Cola');
    expect((await repository.listMesas()).single.nombre, 'Mesa 01');
    expect(tableId, isPositive);
    expect(productId, isPositive);
  });

  test('rejects duplicate rate and product without category', () async {
    final createRate = CrearTarifa(repository);
    await createRate(
      const TarifaDraft(
        nombre: 'Mesa estándar',
        precioHora: 1500,
        activa: true,
      ),
    );
    await expectLater(
      createRate(
        const TarifaDraft(
          nombre: 'Mesa estándar',
          precioHora: 1800,
          activa: true,
        ),
      ),
      throwsA(isA<ConflictError>()),
    );

    await expectLater(
      CrearProducto(repository)(
        const ProductoDraft(
          categoriaId: 999,
          nombre: 'Huérfano',
          precio: 100,
          stock: 1,
          esServicio: false,
          activo: true,
        ),
      ),
      throwsA(isA<ValidationError>()),
    );
  });

  test('updating a product keeps stock and active flags', () async {
    final categoryId = await CrearCategoria(repository)('Snacks');
    final productId = await CrearProducto(repository)(
      ProductoDraft(
        categoriaId: categoryId,
        nombre: 'Papas',
        precio: 500,
        stock: 8,
        esServicio: false,
        activo: true,
      ),
    );

    await ActualizarProducto(repository)(
      productId,
      ProductoDraft(
        categoriaId: categoryId,
        nombre: 'Papas fritas',
        precio: 600,
        stock: 5,
        esServicio: false,
        activo: false,
      ),
    );

    final product = (await repository.listProductos()).single;
    expect(product.nombre, 'Papas fritas');
    expect(product.stock, 5);
    expect(product.activo, isFalse);
  });
}
