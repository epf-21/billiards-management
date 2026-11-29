class CuentaPendiente {
  const CuentaPendiente({
    required this.cuentaId,
    required this.sesionJuegoId,
    required this.mesaNombre,
    required this.total,
    required this.pagado,
  });

  final int cuentaId;
  final int sesionJuegoId;
  final String mesaNombre;
  final int total;
  final int pagado;

  int get saldo => total - pagado;
}
