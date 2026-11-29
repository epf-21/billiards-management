import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';

class ResumenCaja {
  const ResumenCaja({
    required this.turno,
    required this.efectivoEsperado,
    required this.porMetodo,
    required this.tiempoCobrado,
    required this.productosCobrados,
  });

  final TurnoCaja turno;
  final int efectivoEsperado;
  final Map<MetodoPago, int> porMetodo;
  final int tiempoCobrado;
  final int productosCobrados;
}
