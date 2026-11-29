import 'package:pos/domain/sessions/entities/cambio_mesa.dart';
import 'package:pos/domain/sessions/entities/pausa_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';

class SesionDetalle {
  const SesionDetalle({
    required this.sesion,
    required this.pausas,
    required this.cambios,
  });

  final SesionJuego sesion;
  final List<PausaSesion> pausas;
  final List<CambioMesa> cambios;
}
