class DetalleVenta {
  const DetalleVenta({
    required this.id,
    required this.ventaId,
    required this.productoId,
    required this.nombreProducto,
    required this.cantidad,
    required this.precioUnitario,
    required this.subtotal,
  });

  final int id;
  final int ventaId;
  final int productoId;
  final String nombreProducto;
  final int cantidad;
  final int precioUnitario;
  final int subtotal;
}
