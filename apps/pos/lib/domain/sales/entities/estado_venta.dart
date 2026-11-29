enum EstadoVenta {
  pendiente,
  pagada,
  anulada;

  String get dbValue => name;

  static EstadoVenta fromDb(String value) {
    return EstadoVenta.values.firstWhere(
      (estado) => estado.name == value,
      orElse: () => EstadoVenta.pendiente,
    );
  }
}
