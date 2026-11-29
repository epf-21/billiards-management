import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/cuenta.dart';
import 'package:pos/domain/cash/entities/descuento_cuenta.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';

class FinalizarSesion {
  const FinalizarSesion(this._repository, this._now);

  final SessionRepository _repository;
  final DateTime Function() _now;

  Future<Cuenta> call({
    required int sessionId,
    required int userId,
    TipoDescuentoCuenta? discountType,
    int? manualDiscountCents,
  }) async {
    final detail = await _repository.detail(sessionId);
    if (detail == null) throw const NotFoundError('Sesión no encontrada.');
    final quote = Pricing.quote(detail, _now());

    DescuentoCuenta? discount;
    if (discountType == TipoDescuentoCuenta.tarjetaHora) {
      discount = Pricing.cardDiscount(quote);
    } else if (discountType == TipoDescuentoCuenta.entradaManual) {
      if (manualDiscountCents == null) {
        throw const ValidationError('Ingresa el monto del descuento.');
      }
      discount = Pricing.manualDiscount(
        amountCents: manualDiscountCents,
        quote: quote,
      );
    }

    return _repository.finish(
      FinishSessionData(
        sessionId: sessionId,
        userId: userId,
        at: _now(),
        discount: discount,
      ),
    );
  }
}
