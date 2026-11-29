import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';

class MovimientoCaja {
  const MovimientoCaja({
    required this.id,
    required this.turnoCajaId,
    required this.tipo,
    required this.monto,
    required this.motivo,
    required this.cuentaId,
    required this.ventaId,
    required this.usuarioId,
    required this.creadoEn,
  });

  final int id;
  final int turnoCajaId;
  final TipoMovimientoCaja tipo;
  final int monto;
  final String motivo;
  final int? cuentaId;
  final int? ventaId;
  final int usuarioId;
  final DateTime creadoEn;

  int get efectivoDelta => switch (tipo) {
        TipoMovimientoCaja.ingreso => monto,
        TipoMovimientoCaja.retiro => -monto,
        TipoMovimientoCaja.gasto => -monto,
        TipoMovimientoCaja.devolucion => -monto,
      };
}
