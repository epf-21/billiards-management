import 'package:pos/domain/auth/entities/auth_user.dart';
import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/entities/usuario.dart';

class NuevoUsuario {
  const NuevoUsuario({
    required this.nombre,
    required this.usuario,
    required this.rol,
  });

  final String nombre;
  final String usuario;
  final RolUsuario rol;
}

class CambiosUsuario {
  const CambiosUsuario({
    required this.id,
    required this.nombre,
    required this.usuario,
    required this.rol,
    required this.activo,
  });

  final int id;
  final String nombre;
  final String usuario;
  final RolUsuario rol;
  final bool activo;
}

abstract interface class AuthRepository {
  Future<AuthUser?> findByUsername(String username);
  Future<AuthUser?> findAuthById(int id);
  Future<Usuario?> findById(int id);
  Future<List<Usuario>> list();
  Future<int> create(NuevoUsuario user, String hashAcceso);
  Future<void> update(CambiosUsuario user);
  Future<void> updatePassword(int id, String hashAcceso);
  Future<int> countActiveAdmins();
  Future<bool> usernameExists(String username, {int? excludingId});
}
