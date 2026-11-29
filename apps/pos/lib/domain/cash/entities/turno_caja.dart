import 'package:pos/domain/cash/entities/estado_turno_caja.dart';

class TurnoCaja {
  const TurnoCaja({
    required this.id,
    required this.abiertoPorUsuarioId,
    required this.responsableNombre,
    required this.estado,
    required this.montoApertura,
    required this.montoCierre,
    required this.abiertoEn,
    required this.cerradoEn,
  });

  final int id;
  final int abiertoPorUsuarioId;
  final String? responsableNombre;
  final EstadoTurnoCaja estado;
  final int montoApertura;
  final int? montoCierre;
  final DateTime abiertoEn;
  final DateTime? cerradoEn;

  bool get estaAbierto => estado == EstadoTurnoCaja.abierto;
}
