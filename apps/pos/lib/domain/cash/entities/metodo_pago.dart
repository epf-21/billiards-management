enum MetodoPago {
  efectivo,
  qr,
  transferencia;

  String get dbValue => name;

  String get label => switch (this) {
        MetodoPago.efectivo => 'Efectivo',
        MetodoPago.qr => 'QR',
        MetodoPago.transferencia => 'Transferencia',
      };

  bool get afectaEfectivo => this == MetodoPago.efectivo;

  static MetodoPago fromDb(String value) {
    return MetodoPago.values.firstWhere(
      (metodo) => metodo.name == value,
      orElse: () => MetodoPago.efectivo,
    );
  }
}
