import 'package:pos/domain/sales/entities/estado_venta.dart';

class HistorySale {
  const HistorySale({
    required this.id,
    required this.total,
    required this.estado,
    required this.cajero,
    required this.detalle,
    required this.creadoEn,
  });

  final int id;
  final int total;
  final EstadoVenta estado;
  final String cajero;
  final String detalle;
  final DateTime creadoEn;
}
