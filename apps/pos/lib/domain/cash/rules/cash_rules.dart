import 'package:pos/core/errors/app_error.dart';

abstract final class CashRules {
  static void validateAmount(int amountCents) {
    if (amountCents <= 0) {
      throw const ValidationError('El monto debe ser mayor a cero.');
    }
  }

  static void validatePayment({required int amountCents, required int saldo}) {
    validateAmount(amountCents);
    if (saldo <= 0) {
      throw const ConflictError('La cuenta o venta ya está pagada.');
    }
    if (amountCents > saldo) {
      throw const ValidationError('El pago no puede superar el saldo.');
    }
  }

  static int expectedCash({
    required int openingCents,
    required Iterable<int> deltas,
  }) {
    return deltas.fold(openingCents, (total, delta) => total + delta);
  }

  static int difference({
    required int expectedCents,
    required int countedCents,
  }) {
    return countedCents - expectedCents;
  }
}
