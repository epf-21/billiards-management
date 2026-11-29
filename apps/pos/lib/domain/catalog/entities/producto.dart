class Producto {
  const Producto({
    required this.id,
    required this.categoriaId,
    required this.nombre,
    required this.precio,
    required this.stock,
    required this.esServicio,
    required this.activo,
    required this.creadoEn,
    required this.actualizadoEn,
  });

  final int id;
  final int categoriaId;
  final String nombre;
  final int precio;
  final int stock;
  final bool esServicio;
  final bool activo;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
}

class ProductoDraft {
  const ProductoDraft({
    required this.categoriaId,
    required this.nombre,
    required this.precio,
    required this.stock,
    required this.esServicio,
    required this.activo,
  });

  final int categoriaId;
  final String nombre;
  final int precio;
  final int stock;
  final bool esServicio;
  final bool activo;
}
