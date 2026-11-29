import 'package:pos/domain/sales/entities/linea_venta.dart';
import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/repositories/sale_repository.dart';

class CrearVenta {
  const CrearVenta(this._repository);

  final SaleRepository _repository;

  Future<Venta> call({
    required int userId,
    required List<LineaVenta> lines,
    String? notes,
    required DateTime at,
  }) {
    return _repository.create(
      CreateSaleData(userId: userId, lines: lines, notes: notes, at: at),
    );
  }
}
