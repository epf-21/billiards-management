class VentaPendiente {
  const VentaPendiente({
    required this.ventaId,
    required this.total,
    required this.pagado,
    required this.creadoEn,
  });

  final int ventaId;
  final int total;
  final int pagado;
  final DateTime creadoEn;

  int get saldo => total - pagado;
}
