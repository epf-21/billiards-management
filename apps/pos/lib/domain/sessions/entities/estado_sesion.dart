enum EstadoSesion {
  activa,
  enPausa,
  finalizada;

  static EstadoSesion fromDb(String value) {
    return switch (value) {
      'en_pausa' => EstadoSesion.enPausa,
      'finalizada' => EstadoSesion.finalizada,
      _ => EstadoSesion.activa,
    };
  }

  String get dbValue => switch (this) {
        EstadoSesion.activa => 'activa',
        EstadoSesion.enPausa => 'en_pausa',
        EstadoSesion.finalizada => 'finalizada',
      };
}
