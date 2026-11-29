import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/application/auth/usecases/cambiar_password.dart';
import 'package:pos/application/auth/usecases/login.dart';
import 'package:pos/core/theme/app_theme.dart';
import 'package:pos/domain/auth/entities/auth_user.dart';
import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/infrastructure/auth/security/password_hasher_impl.dart';
import 'package:pos/presentation/auth/providers/auth_controller.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/salon/pages/salon_page.dart';
import 'package:pos/presentation/sessions/providers/session_providers.dart';

void main() {
  testWidgets('salon renders free and busy tables from providers', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final now = DateTime.utc(2026, 1, 1, 20);
    final user = Usuario(
      id: 1,
      nombre: 'Administrador',
      usuario: 'admin',
      rol: RolUsuario.administrador,
      activo: true,
      creadoEn: now,
      actualizadoEn: now,
    );
    final rate = Tarifa(
      id: 1,
      nombre: 'Estándar',
      precioHora: 1500,
      activa: true,
      creadoEn: now,
      actualizadoEn: now,
    );
    final busy = Mesa(
      id: 1,
      tarifaId: 1,
      nombre: 'Mesa 1',
      estado: EstadoMesa.ocupada,
      activa: true,
      creadoEn: now,
      actualizadoEn: now,
    );
    final free = Mesa(
      id: 2,
      tarifaId: 1,
      nombre: 'Mesa 2',
      estado: EstadoMesa.libre,
      activa: true,
      creadoEn: now,
      actualizadoEn: now,
    );
    final session = SesionJuego(
      id: 10,
      mesaId: 1,
      tarifaId: 1,
      precioHora: 1500,
      abiertaPorUsuarioId: 1,
      modalidad: ModalidadSesion.libre,
      minutosContratados: null,
      estado: EstadoSesion.activa,
      iniciadaEn: now.subtract(const Duration(minutes: 30)),
      finalizadaEn: null,
      notas: null,
      creadoEn: now,
      actualizadoEn: now,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            (ref) => _TestAuthController(user),
          ),
          tablesProvider.overrideWith((ref) => [busy, free]),
          ratesProvider.overrideWith((ref) => [rate]),
          openSessionsProvider.overrideWith(
            (ref) => [
              SesionDetalle(
                sesion: session,
                pausas: const [],
                cambios: const [],
              ),
            ],
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: SalonPage()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('MESA 1'), findsWidgets);
    expect(find.text('MESA 2'), findsWidgets);
    expect(find.text('LIBRE'), findsWidgets);
    expect(find.text('Pausar'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}

class _TestAuthController extends AuthController {
  _TestAuthController(Usuario user)
    : super(
        login: Login(_FakeAuthRepository(), const PasswordHasherImpl()),
        cambiarPassword: CambiarPassword(
          _FakeAuthRepository(),
          const PasswordHasherImpl(),
        ),
        repository: _FakeAuthRepository(),
      ) {
    state = user;
  }
}

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<AuthUser?> findAuthById(int id) async => null;

  @override
  Future<Usuario?> findById(int id) async => null;

  @override
  Future<AuthUser?> findByUsername(String username) async => null;

  @override
  Future<int> countActiveAdmins() async => 1;

  @override
  Future<int> create(NuevoUsuario user, String hashAcceso) async => 0;

  @override
  Future<List<Usuario>> list() async => const [];

  @override
  Future<void> update(CambiosUsuario user) async {}

  @override
  Future<void> updatePassword(int id, String hashAcceso) async {}

  @override
  Future<bool> usernameExists(String username, {int? excludingId}) async =>
      false;
}
