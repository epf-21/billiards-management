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
import 'package:pos/domain/reports/entities/report_shift.dart';
import 'package:pos/domain/reports/entities/report_summary.dart';
import 'package:pos/infrastructure/auth/security/password_hasher_impl.dart';
import 'package:pos/presentation/auth/providers/auth_controller.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/reports/pages/reports_page.dart';
import 'package:pos/presentation/reports/providers/report_providers.dart';

void main() {
  testWidgets('reports page renders summary at mobile width', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final now = DateTime(2026, 1, 1, 20);
    final user = Usuario(
      id: 1,
      nombre: 'Administrador',
      usuario: 'admin',
      rol: RolUsuario.administrador,
      activo: true,
      creadoEn: now,
      actualizadoEn: now,
    );
    final summary = ReportSummary(
      totalCents: 900,
      timeCents: 300,
      productCents: 600,
      discountsCents: 50,
      cashCents: 600,
      qrCents: 300,
      transferCents: 0,
      ticketsCount: 3,
      hours: const [ReportHour(hour: 18, amountCents: 900)],
      products: const [
        ReportProduct(name: 'Coca-Cola', quantity: 3, amountCents: 900),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            (ref) => _TestAuthController(user),
          ),
          reportShiftsProvider.overrideWith(
            (ref, filter) => [
              ReportShift(
                id: 1,
                userId: 1,
                userName: 'Administrador',
                state: 'abierto',
                openingCents: 5000,
                closingCents: null,
                openedAt: now,
                closedAt: null,
              ),
            ],
          ),
          reportSummaryProvider.overrideWith((ref, filter) => summary),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: ReportsPage()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('REPORTES'), findsOneWidget);
    expect(find.text('TOTAL COBRADO'), findsOneWidget);
    expect(find.text('COBROS POR MÉTODO'), findsOneWidget);
    expect(find.text('Coca-Cola'), findsOneWidget);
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
