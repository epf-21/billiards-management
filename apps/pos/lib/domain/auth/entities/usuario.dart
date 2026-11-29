import 'package:pos/domain/auth/entities/rol_usuario.dart';

class Usuario {
  const Usuario({
    required this.id,
    required this.nombre,
    required this.usuario,
    required this.rol,
    required this.activo,
    required this.creadoEn,
    required this.actualizadoEn,
  });

  final int id;
  final String nombre;
  final String usuario;
  final RolUsuario rol;
  final bool activo;
  final DateTime creadoEn;
  final DateTime actualizadoEn;

  bool get esAdministrador => rol == RolUsuario.administrador;
}
