enum ModalidadSesion {
  libre,
  tiempoDefinido;

  static ModalidadSesion fromDb(String value) {
    return value == 'tiempo_definido'
        ? ModalidadSesion.tiempoDefinido
        : ModalidadSesion.libre;
  }

  String get dbValue => switch (this) {
        ModalidadSesion.libre => 'libre',
        ModalidadSesion.tiempoDefinido => 'tiempo_definido',
      };

  String get label =>
      this == ModalidadSesion.libre ? 'Tiempo libre' : 'Tiempo definido';
}
