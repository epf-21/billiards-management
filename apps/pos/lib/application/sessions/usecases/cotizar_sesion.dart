import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';

class CotizarSesion {
  const CotizarSesion(this._repository, this._now);

  final SessionRepository _repository;
  final DateTime Function() _now;

  Future<({SesionDetalle detalle, SessionQuote quote})> call(int sessionId) async {
    final detail = await _repository.detail(sessionId);
    if (detail == null) throw const NotFoundError('Sesión no encontrada.');
    return (detalle: detail, quote: Pricing.quote(detail, _now()));
  }
}
