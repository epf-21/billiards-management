class MovimientoInventario {
  const MovimientoInventario({
    required this.id,
    required this.productoId,
    required this.tipo,
    required this.cantidad,
    required this.detalleVentaId,
    required this.motivo,
    required this.usuarioId,
    required this.creadoEn,
  });

  final int id;
  final int productoId;
  final String tipo;
  final int cantidad;
  final int? detalleVentaId;
  final String? motivo;
  final int usuarioId;
  final DateTime creadoEn;
}
