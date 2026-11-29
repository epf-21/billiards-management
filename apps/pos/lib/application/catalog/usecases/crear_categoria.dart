import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/domain/catalog/rules/catalog_rules.dart';

class CrearCategoria {
  const CrearCategoria(this._repository);
  final CatalogRepository _repository;

  Future<int> call(String nombre) async {
    CatalogRules.validateCategoria(nombre);
    final normalized = nombre.trim();
    if (await _repository.categoriaNombreExists(normalized)) {
      throw const ConflictError('Ya existe una categoría con ese nombre.');
    }
    return _repository.createCategoria(normalized);
  }
}
