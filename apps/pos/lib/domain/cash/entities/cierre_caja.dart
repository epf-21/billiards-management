import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';

class CierreCaja {
  const CierreCaja({
    required this.turno,
    required this.efectivoEsperado,
    required this.efectivoContado,
    required this.diferencia,
    required this.porMetodo,
    required this.tiempoCobrado,
    required this.productosCobrados,
  });

  final TurnoCaja turno;
  final int efectivoEsperado;
  final int efectivoContado;
  final int diferencia;
  final Map<MetodoPago, int> porMetodo;
  final int tiempoCobrado;
  final int productosCobrados;
}
