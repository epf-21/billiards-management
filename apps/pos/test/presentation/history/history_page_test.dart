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
import 'package:pos/domain/history/entities/history_result.dart';
import 'package:pos/domain/history/entities/history_sale.dart';
import 'package:pos/domain/history/entities/history_session.dart';
import 'package:pos/domain/sales/entities/estado_venta.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/infrastructure/auth/security/password_hasher_impl.dart';
import 'package:pos/presentation/auth/providers/auth_controller.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/history/pages/history_page.dart';
import 'package:pos/presentation/history/providers/history_providers.dart';

void main() {
  final now = DateTime(2026, 1, 1, 12);
  final user = Usuario(
    id: 1,
    nombre: 'Administrador',
    usuario: 'admin',
    rol: RolUsuario.administrador,
    activo: true,
    creadoEn: now,
    actualizadoEn: now,
  );
  final result = HistoryResult(
    sales: [
      HistorySale(
        id: 12,
        total: 600,
        estado: EstadoVenta.pagada,
        cajero: 'Administrador',
        detalle: 'Coca-Cola x2',
        creadoEn: now.subtract(const Duration(hours: 1)),
      ),
    ],
    sessions: [
      HistorySession(
        id: 7,
        mesa: 'Mesa 1',
        cajero: 'Administrador',
        estado: EstadoSesion.finalizada,
        iniciadaEn: now.subtract(const Duration(hours: 2)),
        finalizadaEn: now.subtract(const Duration(hours: 1)),
        precioHora: 1500,
        montoCuenta: 750,
        estadoCuenta: 'pagada',
      ),
    ],
  );

  testWidgets('history page renders sales and sessions', (tester) async {
    tester.view.physicalSize = const Size(1600, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            (ref) => _TestAuthController(user),
          ),
          historyProvider.overrideWith((ref, filter) => result),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: HistoryPage()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('HISTORIAL'), findsOneWidget);
    expect(find.text('Venta #12'), findsOneWidget);
    expect(find.text('Coca-Cola x2'), findsOneWidget);
    await tester.tap(find.text('MESAS'));
    await tester.pump();
    expect(find.text('Mesa 1'), findsOneWidget);
    expect(find.textContaining('Administrador'), findsWidgets);
  });

  testWidgets('history page renders at mobile width', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            (ref) => _TestAuthController(user),
          ),
          historyProvider.overrideWith((ref, filter) => result),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: HistoryPage()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('HISTORIAL'), findsOneWidget);
    expect(find.text('Venta #12'), findsOneWidget);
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
