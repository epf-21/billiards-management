enum RolUsuario {
  administrador,
  cajero;

  static RolUsuario fromDb(String value) {
    return switch (value) {
      'administrador' => RolUsuario.administrador,
      _ => RolUsuario.cajero,
    };
  }

  String get dbValue => name;
  String get label =>
      this == RolUsuario.administrador ? 'Administrador' : 'Cajero';
}
