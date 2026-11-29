class Tarifa {
  const Tarifa({
    required this.id,
    required this.nombre,
    required this.precioHora,
    required this.activa,
    required this.creadoEn,
    required this.actualizadoEn,
  });

  final int id;
  final String nombre;
  final int precioHora;
  final bool activa;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
}

class TarifaDraft {
  const TarifaDraft({
    required this.nombre,
    required this.precioHora,
    required this.activa,
  });

  final String nombre;
  final int precioHora;
  final bool activa;
}
