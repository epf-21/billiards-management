import 'package:pos/core/errors/app_error.dart';

abstract final class SaleRules {
  static void validateLines(Iterable<int> quantities) {
    if (quantities.isEmpty) {
      throw const ValidationError('Agrega al menos un producto.');
    }
    if (quantities.any((quantity) => quantity <= 0)) {
      throw const ValidationError('Las cantidades deben ser mayores a cero.');
    }
  }

  static int subtotal({required int quantity, required int unitPrice}) {
    return quantity * unitPrice;
  }

  static int total(Iterable<int> subtotals) {
    return subtotals.fold(0, (sum, subtotal) => sum + subtotal);
  }
}
