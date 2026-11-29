import 'package:pos/domain/cash/entities/metodo_pago.dart';

class Pago {
  const Pago({
    required this.id,
    required this.turnoCajaId,
    required this.cuentaId,
    required this.ventaId,
    required this.metodo,
    required this.monto,
    required this.referencia,
    required this.pagadoEn,
    required this.creadoPorUsuarioId,
  });

  final int id;
  final int turnoCajaId;
  final int? cuentaId;
  final int? ventaId;
  final MetodoPago metodo;
  final int monto;
  final String? referencia;
  final DateTime pagadoEn;
  final int creadoPorUsuarioId;

  bool get esCuenta => cuentaId != null;
  bool get esVenta => ventaId != null;
}
