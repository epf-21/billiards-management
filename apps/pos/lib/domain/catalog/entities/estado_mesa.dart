enum EstadoMesa {
  libre,
  ocupada,
  reservada,
  mantenimiento;

  static EstadoMesa fromDb(String value) {
    return switch (value) {
      'ocupada' => EstadoMesa.ocupada,
      'reservada' => EstadoMesa.reservada,
      'mantenimiento' => EstadoMesa.mantenimiento,
      _ => EstadoMesa.libre,
    };
  }

  String get dbValue => name;
  String get label => switch (this) {
    EstadoMesa.libre => 'Libre',
    EstadoMesa.ocupada => 'Ocupada',
    EstadoMesa.reservada => 'Reservada',
    EstadoMesa.mantenimiento => 'Mantenimiento',
  };
}
