import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/domain/auth/rules/password_hasher.dart';

class Login {
  const Login(this._repository, this._hasher);

  final AuthRepository _repository;
  final PasswordHasher _hasher;

  Future<Usuario> call({
    required String username,
    required String password,
  }) async {
    final normalized = username.trim().toLowerCase();
    if (normalized.isEmpty || password.isEmpty) {
      throw const AppError(
        code: 'invalid_credentials',
        message: 'Usuario o contraseña incorrectos.',
      );
    }

    final authUser = await _repository.findByUsername(normalized);
    if (authUser == null || !authUser.usuario.activo) {
      throw const AppError(
        code: 'invalid_credentials',
        message: 'Usuario o contraseña incorrectos.',
      );
    }

    final valid = await _hasher.verify(
      password: password,
      storedHash: authUser.hashAcceso,
    );
    if (!valid) {
      throw const AppError(
        code: 'invalid_credentials',
        message: 'Usuario o contraseña incorrectos.',
      );
    }

    return authUser.usuario;
  }
}
