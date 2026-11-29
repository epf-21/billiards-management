import 'package:pos/domain/sales/entities/detalle_venta.dart';
import 'package:pos/domain/sales/entities/estado_venta.dart';

class Venta {
  const Venta({
    required this.id,
    required this.turnoCajaId,
    required this.montoTotal,
    required this.estado,
    required this.notas,
    required this.creadoPorUsuarioId,
    required this.creadoEn,
    required this.items,
  });

  final int id;
  final int? turnoCajaId;
  final int montoTotal;
  final EstadoVenta estado;
  final String? notas;
  final int creadoPorUsuarioId;
  final DateTime creadoEn;
  final List<DetalleVenta> items;
}
