import 'package:pos/domain/sessions/entities/estado_sesion.dart';

class HistorySession {
  const HistorySession({
    required this.id,
    required this.mesa,
    required this.cajero,
    required this.estado,
    required this.iniciadaEn,
    required this.finalizadaEn,
    required this.precioHora,
    required this.montoCuenta,
    required this.estadoCuenta,
  });

  final int id;
  final String mesa;
  final String cajero;
  final EstadoSesion estado;
  final DateTime iniciadaEn;
  final DateTime? finalizadaEn;
  final int precioHora;
  final int? montoCuenta;
  final String? estadoCuenta;
}
