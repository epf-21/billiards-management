import 'package:flutter_test/flutter_test.dart';
import 'package:pos/application/auth/usecases/actualizar_usuario.dart';
import 'package:pos/application/auth/usecases/bootstrap_admin.dart';
import 'package:pos/application/auth/usecases/login.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/infrastructure/auth/drift/usuario_dao.dart';
import 'package:pos/infrastructure/auth/repositories/auth_repository_impl.dart';
import 'package:pos/infrastructure/auth/security/password_hasher_impl.dart';
import 'package:pos/infrastructure/database/app_database.dart';

void main() {
  late AppDatabase database;
  late AuthRepositoryImpl repository;
  const hasher = PasswordHasherImpl();

  setUp(() {
    database = AppDatabase.inMemory();
    repository = AuthRepositoryImpl(UsuarioDao(database));
  });

  tearDown(() => database.close());

  test('bootstrap creates an admin and login works', () async {
    await BootstrapAdmin(repository, hasher)();
    await BootstrapAdmin(repository, hasher)();

    final admins = await repository.countActiveAdmins();
    expect(admins, 1);

    final user = await Login(repository, hasher)(
      username: 'ADMIN',
      password: 'admin123',
    );
    expect(user.usuario, 'admin');
    expect(user.rol, RolUsuario.administrador);
  });

  test('login rejects wrong password and inactive user', () async {
    await BootstrapAdmin(repository, hasher)();
    final login = Login(repository, hasher);

    await expectLater(
      login(username: 'admin', password: 'bad'),
      throwsA(isA<AppError>()),
    );

    final admin = (await repository.findByUsername('admin'))!;
    await repository.update(
      CambiosUsuario(
        id: admin.usuario.id,
        nombre: admin.usuario.nombre,
        usuario: admin.usuario.usuario,
        rol: RolUsuario.cajero,
        activo: false,
      ),
    );

    await expectLater(
      login(username: 'admin', password: 'admin123'),
      throwsA(isA<AppError>()),
    );
  });

  test('last active admin cannot be demoted', () async {
    await BootstrapAdmin(repository, hasher)();
    final admin = (await repository.findByUsername('admin'))!.usuario;
    final update = ActualizarUsuario(repository);

    await expectLater(
      update(
        actor: admin,
        id: admin.id,
        nombre: admin.nombre,
        usuario: admin.usuario,
        rol: RolUsuario.cajero,
        activo: true,
      ),
      throwsA(isA<ConflictError>()),
    );
  });
}
