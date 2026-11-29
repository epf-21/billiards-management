import 'package:pos/domain/catalog/entities/estado_mesa.dart';

class Mesa {
  const Mesa({
    required this.id,
    required this.tarifaId,
    required this.nombre,
    required this.estado,
    required this.activa,
    required this.creadoEn,
    required this.actualizadoEn,
  });

  final int id;
  final int tarifaId;
  final String nombre;
  final EstadoMesa estado;
  final bool activa;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
}

class MesaDraft {
  const MesaDraft({
    required this.tarifaId,
    required this.nombre,
    required this.estado,
    required this.activa,
  });

  final int tarifaId;
  final String nombre;
  final EstadoMesa estado;
  final bool activa;
}
