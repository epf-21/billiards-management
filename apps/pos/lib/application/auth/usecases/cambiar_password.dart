import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/domain/auth/rules/password_hasher.dart';
import 'package:pos/domain/auth/rules/password_policy.dart';

class CambiarPassword {
  const CambiarPassword(this._repository, this._hasher);

  final AuthRepository _repository;
  final PasswordHasher _hasher;

  Future<void> call({
    required int userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    final authUser = await _repository.findAuthById(userId);
    if (authUser == null) {
      throw const NotFoundError('Usuario no encontrado.');
    }

    final valid = await _hasher.verify(
      password: currentPassword,
      storedHash: authUser.hashAcceso,
    );
    if (!valid) {
      throw const AppError(
        code: 'invalid_password',
        message: 'La contraseña actual no es correcta.',
      );
    }

    PasswordPolicy.validate(newPassword);
    final hash = await _hasher.hash(newPassword);
    await _repository.updatePassword(userId, hash);
  }
}
