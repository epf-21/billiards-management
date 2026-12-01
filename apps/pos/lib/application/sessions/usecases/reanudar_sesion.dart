import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';

class ReanudarSesion {
  const ReanudarSesion(this._repository, this._now);

  final SessionRepository _repository;
  final DateTime Function() _now;

  Future<void> call(int sessionId) async {
    final detail = await _repository.detail(sessionId);
    if (detail == null) throw const NotFoundError('Sesión no encontrada.');
    final now = _now();
    final convertToFree =
        Pricing.limitSeconds(detail.sesion) != null &&
        Pricing.remainingSeconds(detail, now) <= 0;
    await _repository.resume(sessionId, now, convertToFree: convertToFree);
  }
}
