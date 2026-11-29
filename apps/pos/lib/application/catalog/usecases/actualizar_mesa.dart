import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/domain/catalog/rules/catalog_rules.dart';

class ActualizarMesa {
  const ActualizarMesa(this._repository);
  final CatalogRepository _repository;

  Future<void> call(int id, MesaDraft draft) async {
    CatalogRules.validateMesa(nombre: draft.nombre, tarifaId: draft.tarifaId);
    final tarifa = await _repository.tarifaById(draft.tarifaId);
    if (tarifa == null || !tarifa.activa) {
      throw const ValidationError('Selecciona una tarifa activa.');
    }
    final normalized = draft.nombre.trim();
    if (await _repository.mesaNombreExists(normalized, excludingId: id)) {
      throw const ConflictError('Ya existe una mesa con ese nombre.');
    }
    await _repository.updateMesa(
      id,
      MesaDraft(
        tarifaId: draft.tarifaId,
        nombre: normalized,
        estado: draft.estado,
        activa: draft.activa,
      ),
    );
  }
}
