enum TipoDescuentoCuenta {
  tarjetaHora,
  entradaManual;

  String get dbValue => switch (this) {
        TipoDescuentoCuenta.tarjetaHora => 'tarjeta_hora',
        TipoDescuentoCuenta.entradaManual => 'entrada_manual',
      };
}

class DescuentoCuenta {
  const DescuentoCuenta({
    required this.tipo,
    required this.monto,
    required this.horasDescontadas,
    required this.precioHora,
  });

  final TipoDescuentoCuenta tipo;
  final int monto;
  final int? horasDescontadas;
  final int? precioHora;
}
