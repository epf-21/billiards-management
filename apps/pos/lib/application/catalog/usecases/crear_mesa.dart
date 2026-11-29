import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';
import 'package:pos/domain/catalog/rules/catalog_rules.dart';

class CrearMesa {
  const CrearMesa(this._repository);
  final CatalogRepository _repository;

  Future<int> call(MesaDraft draft) async {
    CatalogRules.validateMesa(nombre: draft.nombre, tarifaId: draft.tarifaId);
    final tarifa = await _repository.tarifaById(draft.tarifaId);
    if (tarifa == null || !tarifa.activa) {
      throw const ValidationError('Selecciona una tarifa activa.');
    }
    final normalized = draft.nombre.trim();
    if (await _repository.mesaNombreExists(normalized)) {
      throw const ConflictError('Ya existe una mesa con ese nombre.');
    }
    return _repository.createMesa(
      MesaDraft(
        tarifaId: draft.tarifaId,
        nombre: normalized,
        estado: draft.estado,
        activa: draft.activa,
      ),
    );
  }
}
