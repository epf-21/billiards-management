import 'package:pos/core/errors/app_error.dart';

abstract final class PasswordPolicy {
  static const minLength = 6;
  static const maxLength = 128;

  static void validate(String password) {
    if (password.length < minLength) {
      throw const ValidationError(
        'La contraseña debe tener al menos 6 caracteres.',
      );
    }
    if (password.length > maxLength) {
      throw const ValidationError('La contraseña es demasiado larga.');
    }
  }
}
