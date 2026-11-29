import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/auth/usecases/actualizar_usuario.dart';
import 'package:pos/application/auth/usecases/bootstrap_admin.dart';
import 'package:pos/application/auth/usecases/cambiar_password.dart';
import 'package:pos/application/auth/usecases/crear_usuario.dart';
import 'package:pos/application/auth/usecases/listar_usuarios.dart';
import 'package:pos/application/auth/usecases/login.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/domain/auth/rules/password_hasher.dart';
import 'package:pos/infrastructure/auth/drift/usuario_dao.dart';
import 'package:pos/infrastructure/auth/repositories/auth_repository_impl.dart';
import 'package:pos/infrastructure/auth/security/password_hasher_impl.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/auth/providers/auth_controller.dart';

final passwordHasherProvider = Provider<PasswordHasher>(
  (ref) => const PasswordHasherImpl(),
);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final database = ref.watch(databaseProvider).requireValue;
  return AuthRepositoryImpl(UsuarioDao(database));
});

final bootstrapAdminProvider = FutureProvider<void>((ref) async {
  final database = await ref.watch(databaseProvider.future);
  final repository = AuthRepositoryImpl(UsuarioDao(database));
  final hasher = ref.watch(passwordHasherProvider);
  await BootstrapAdmin(repository, hasher)();
});

final appBootstrapProvider = FutureProvider<void>((ref) async {
  await ref.watch(databaseProvider.future);
  await ref.watch(bootstrapAdminProvider.future);
});

final loginProvider = Provider<Login>((ref) {
  return Login(
    ref.watch(authRepositoryProvider),
    ref.watch(passwordHasherProvider),
  );
});

final cambiarPasswordProvider = Provider<CambiarPassword>((ref) {
  return CambiarPassword(
    ref.watch(authRepositoryProvider),
    ref.watch(passwordHasherProvider),
  );
});

final authControllerProvider = StateNotifierProvider<AuthController, Usuario?>((
  ref,
) {
  return AuthController(
    login: ref.watch(loginProvider),
    cambiarPassword: ref.watch(cambiarPasswordProvider),
    repository: ref.watch(authRepositoryProvider),
  );
});

final listarUsuariosProvider = FutureProvider<List<Usuario>>((ref) {
  return ListarUsuarios(ref.watch(authRepositoryProvider))();
});

final crearUsuarioProvider = Provider<CrearUsuario>((ref) {
  return CrearUsuario(
    ref.watch(authRepositoryProvider),
    ref.watch(passwordHasherProvider),
  );
});

final actualizarUsuarioProvider = Provider<ActualizarUsuario>((ref) {
  return ActualizarUsuario(ref.watch(authRepositoryProvider));
});
