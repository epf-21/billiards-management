import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';

class CambiarMesa {
  const CambiarMesa(this._repository, this._now);

  final SessionRepository _repository;
  final DateTime Function() _now;

  Future<SesionJuego> call({
    required int sessionId,
    required int targetTableId,
  }) {
    return _repository.changeTable(
      sessionId: sessionId,
      targetTableId: targetTableId,
      at: _now(),
    );
  }
}
