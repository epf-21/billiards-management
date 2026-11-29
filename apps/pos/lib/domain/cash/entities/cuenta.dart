class Cuenta {
  const Cuenta({
    required this.id,
    required this.sesionJuegoId,
    required this.montoTiempo,
    required this.montoDescuento,
    required this.montoTotal,
    required this.estado,
    required this.creadoEn,
  });

  final int id;
  final int sesionJuegoId;
  final int montoTiempo;
  final int montoDescuento;
  final int montoTotal;
  final String estado;
  final DateTime creadoEn;
}
