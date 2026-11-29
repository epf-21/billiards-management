import 'package:pos/domain/sales/entities/linea_venta.dart';
import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/entities/venta_pendiente.dart';

class CreateSaleData {
  const CreateSaleData({
    required this.userId,
    required this.lines,
    required this.notes,
    required this.at,
  });

  final int userId;
  final List<LineaVenta> lines;
  final String? notes;
  final DateTime at;
}

class CancelSaleData {
  const CancelSaleData({
    required this.saleId,
    required this.userId,
    required this.reason,
    required this.at,
  });

  final int saleId;
  final int userId;
  final String reason;
  final DateTime at;
}

abstract interface class SaleRepository {
  Future<Venta> create(CreateSaleData data);
  Future<Venta> cancel(CancelSaleData data);
  Future<Venta?> detail(int saleId);
  Future<List<Venta>> recent({int limit = 20});
  Future<List<VentaPendiente>> pending();
}
