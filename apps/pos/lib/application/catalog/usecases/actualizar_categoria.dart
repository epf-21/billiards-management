import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/domain/catalog/rules/catalog_rules.dart';

class ActualizarCategoria {
  const ActualizarCategoria(this._repository);
  final CatalogRepository _repository;

  Future<void> call(int id, String nombre) async {
    CatalogRules.validateCategoria(nombre);
    final normalized = nombre.trim();
    if (await _repository.categoriaNombreExists(normalized, excludingId: id)) {
      throw const ConflictError('Ya existe una categoría con ese nombre.');
    }
    await _repository.updateCategoria(id, normalized);
  }
}
