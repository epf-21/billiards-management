import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/auth/usecases/cambiar_password.dart';
import 'package:pos/application/auth/usecases/login.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';

class AuthController extends StateNotifier<Usuario?> {
  AuthController({
    required Login login,
    required CambiarPassword cambiarPassword,
    required AuthRepository repository,
  }) : _login = login,
       _cambiarPassword = cambiarPassword,
       _repository = repository,
       super(null);

  final Login _login;
  final CambiarPassword _cambiarPassword;
  final AuthRepository _repository;

  Future<void> login({
    required String username,
    required String password,
  }) async {
    final user = await _login(username: username, password: password);
    state = user;
  }

  void logout() => state = null;

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final user = state;
    if (user == null) return;
    await _cambiarPassword(
      userId: user.id,
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
    final refreshed = await _repository.findById(user.id);
    if (refreshed != null) state = refreshed;
  }
}
