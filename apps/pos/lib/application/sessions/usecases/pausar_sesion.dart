import 'package:pos/domain/sessions/repositories/session_repository.dart';

class PausarSesion {
  const PausarSesion(this._repository, this._now);

  final SessionRepository _repository;
  final DateTime Function() _now;

  Future<void> call(int sessionId) => _repository.pause(sessionId, _now());
}
