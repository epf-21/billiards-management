import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/domain/auth/rules/password_hasher.dart';
import 'package:pos/domain/auth/rules/password_policy.dart';

class CrearUsuario {
  const CrearUsuario(this._repository, this._hasher);

  final AuthRepository _repository;
  final PasswordHasher _hasher;

  Future<int> call({
    required Usuario actor,
    required String nombre,
    required String usuario,
    required RolUsuario rol,
    required String password,
  }) async {
    if (!actor.esAdministrador) {
      throw const AppError(
        code: 'forbidden',
        message: 'Solo un administrador puede crear usuarios.',
      );
    }

    final normalized = usuario.trim().toLowerCase();
    if (nombre.trim().isEmpty || normalized.isEmpty) {
      throw const ValidationError('Completa nombre y usuario.');
    }
    if (await _repository.usernameExists(normalized)) {
      throw const ConflictError('El usuario ya existe.');
    }
    PasswordPolicy.validate(password);

    final hash = await _hasher.hash(password);
    return _repository.create(
      NuevoUsuario(nombre: nombre.trim(), usuario: normalized, rol: rol),
      hash,
    );
  }
}
