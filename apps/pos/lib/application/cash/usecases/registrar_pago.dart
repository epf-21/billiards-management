import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';
import 'package:pos/domain/cash/rules/cash_rules.dart';

class RegistrarPago {
  const RegistrarPago(this._repository);

  final CashRepository _repository;

  Future<Pago> call({
    required int userId,
    required int? cuentaId,
    required int? ventaId,
    required MetodoPago metodo,
    required int amountCents,
    required String? referencia,
    required DateTime at,
  }) {
    if ((cuentaId == null) == (ventaId == null)) {
      throw const ValidationError(
        'El pago debe aplicar a una cuenta o a una venta.',
      );
    }
    CashRules.validateAmount(amountCents);
    return _repository.registerPayment(
      RegisterPaymentData(
        userId: userId,
        cuentaId: cuentaId,
        ventaId: ventaId,
        metodo: metodo,
        amountCents: amountCents,
        referencia: referencia,
        at: at,
      ),
    );
  }
}
