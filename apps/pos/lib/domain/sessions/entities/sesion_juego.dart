import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';

class SesionJuego {
  const SesionJuego({
    required this.id,
    required this.mesaId,
    required this.tarifaId,
    required this.precioHora,
    required this.abiertaPorUsuarioId,
    required this.modalidad,
    required this.minutosContratados,
    required this.estado,
    required this.iniciadaEn,
    required this.finalizadaEn,
    required this.notas,
    required this.creadoEn,
    required this.actualizadoEn,
  });

  final int id;
  final int mesaId;
  final int tarifaId;
  final int precioHora;
  final int abiertaPorUsuarioId;
  final ModalidadSesion modalidad;
  final int? minutosContratados;
  final EstadoSesion estado;
  final DateTime iniciadaEn;
  final DateTime? finalizadaEn;
  final String? notas;
  final DateTime creadoEn;
  final DateTime actualizadoEn;

  bool get estaPausada => estado == EstadoSesion.enPausa;
}
