import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/domain/catalog/rules/catalog_rules.dart';

class ActualizarTarifa {
  const ActualizarTarifa(this._repository);
  final CatalogRepository _repository;

  Future<void> call(int id, TarifaDraft draft) async {
    CatalogRules.validateTarifa(
      nombre: draft.nombre,
      precioHora: draft.precioHora,
    );
    final normalized = draft.nombre.trim();
    if (await _repository.tarifaNombreExists(normalized, excludingId: id)) {
      throw const ConflictError('Ya existe una tarifa con ese nombre.');
    }
    await _repository.updateTarifa(
      id,
      TarifaDraft(
        nombre: normalized,
        precioHora: draft.precioHora,
        activa: draft.activa,
      ),
    );
  }
}
