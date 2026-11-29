import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/domain/auth/rules/password_hasher.dart';

class BootstrapAdmin {
  const BootstrapAdmin(this._repository, this._hasher);

  static const defaultUsername = 'admin';
  static const defaultPassword = 'admin123';

  final AuthRepository _repository;
  final PasswordHasher _hasher;

  Future<void> call() async {
    if (await _repository.countActiveAdmins() > 0) return;
    if (await _repository.usernameExists(defaultUsername)) return;

    final hash = await _hasher.hash(defaultPassword);
    await _repository.create(
      const NuevoUsuario(
        nombre: 'Administrador',
        usuario: defaultUsername,
        rol: RolUsuario.administrador,
      ),
      hash,
    );
  }
}
