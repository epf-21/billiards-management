enum EstadoTurnoCaja {
  abierto,
  cerrado;

  String get dbValue => name;

  static EstadoTurnoCaja fromDb(String value) {
    return EstadoTurnoCaja.values.firstWhere(
      (estado) => estado.name == value,
      orElse: () => EstadoTurnoCaja.cerrado,
    );
  }
}
