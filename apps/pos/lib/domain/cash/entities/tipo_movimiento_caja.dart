enum TipoMovimientoCaja {
  ingreso,
  retiro,
  gasto,
  devolucion;

  String get dbValue => name;

  String get label => switch (this) {
        TipoMovimientoCaja.ingreso => 'Ingreso',
        TipoMovimientoCaja.retiro => 'Retiro',
        TipoMovimientoCaja.gasto => 'Gasto',
        TipoMovimientoCaja.devolucion => 'Devolución',
      };

  static TipoMovimientoCaja fromDb(String value) {
    return TipoMovimientoCaja.values.firstWhere(
      (tipo) => tipo.name == value,
      orElse: () => TipoMovimientoCaja.ingreso,
    );
  }
}
