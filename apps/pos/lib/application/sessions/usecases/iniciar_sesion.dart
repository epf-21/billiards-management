import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';

class IniciarSesion {
  const IniciarSesion(this._repository, this._now, this._hasOpenShift);

  final SessionRepository _repository;
  final DateTime Function() _now;
  final Future<bool> Function() _hasOpenShift;

  Future<SesionJuego> call({
    required int tableId,
    required int userId,
    required ModalidadSesion mode,
    int? contractedMinutes,
  }) async {
    if (!await _hasOpenShift()) {
      throw const ConflictError(
        'Abre un turno de caja antes de iniciar una sesión.',
      );
    }
    if (tableId <= 0 || userId <= 0) {
      throw const ValidationError('Selecciona una mesa válida.');
    }
    if (mode == ModalidadSesion.tiempoDefinido &&
        (contractedMinutes == null || contractedMinutes <= 0)) {
      throw const ValidationError('Indica los minutos contratados.');
    }
    return _repository.start(
      StartSessionData(
        tableId: tableId,
        userId: userId,
        mode: mode,
        contractedMinutes: mode == ModalidadSesion.tiempoDefinido
            ? contractedMinutes
            : null,
        at: _now(),
      ),
    );
  }
}
