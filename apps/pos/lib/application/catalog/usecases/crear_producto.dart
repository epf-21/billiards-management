import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/domain/catalog/rules/catalog_rules.dart';

class CrearProducto {
  const CrearProducto(this._repository);
  final CatalogRepository _repository;

  Future<int> call(ProductoDraft draft) async {
    CatalogRules.validateProducto(
      nombre: draft.nombre,
      categoriaId: draft.categoriaId,
      precio: draft.precio,
      stock: draft.stock,
    );
    final categoria = await _repository.categoriaById(draft.categoriaId);
    if (categoria == null) {
      throw const ValidationError('Selecciona una categoría válida.');
    }
    return _repository.createProducto(
      ProductoDraft(
        categoriaId: draft.categoriaId,
        nombre: draft.nombre.trim(),
        precio: draft.precio,
        stock: draft.stock,
        esServicio: draft.esServicio,
        activo: draft.activo,
      ),
    );
  }
}
