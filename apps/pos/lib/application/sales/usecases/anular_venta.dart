import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/repositories/sale_repository.dart';

class AnularVenta {
  const AnularVenta(this._repository);

  final SaleRepository _repository;

  Future<Venta> call({
    required int saleId,
    required int userId,
    required String reason,
    required DateTime at,
  }) {
    return _repository.cancel(
      CancelSaleData(saleId: saleId, userId: userId, reason: reason, at: at),
    );
  }
}
