class CambioMesa {
  const CambioMesa({
    required this.id,
    required this.sesionJuegoId,
    required this.mesaOrigenId,
    required this.mesaDestinoId,
    required this.cambiadaEn,
    required this.minutosJugados,
    required this.precioHora,
    required this.monto,
  });

  final int id;
  final int sesionJuegoId;
  final int mesaOrigenId;
  final int mesaDestinoId;
  final DateTime cambiadaEn;
  final int minutosJugados;
  final int precioHora;
  final int monto;
}
