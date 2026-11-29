import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/domain/catalog/rules/catalog_rules.dart';

class CrearTarifa {
  const CrearTarifa(this._repository);
  final CatalogRepository _repository;

  Future<int> call(TarifaDraft draft) async {
    CatalogRules.validateTarifa(
      nombre: draft.nombre,
      precioHora: draft.precioHora,
    );
    final normalized = draft.nombre.trim();
    if (await _repository.tarifaNombreExists(normalized)) {
      throw const ConflictError('Ya existe una tarifa con ese nombre.');
    }
    return _repository.createTarifa(
      TarifaDraft(
        nombre: normalized,
        precioHora: draft.precioHora,
        activa: draft.activa,
      ),
    );
  }
}
