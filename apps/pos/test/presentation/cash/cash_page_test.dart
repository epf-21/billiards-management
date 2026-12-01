import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/theme/app_theme.dart';
import 'package:pos/domain/cash/entities/cuenta_pendiente.dart';
import 'package:pos/domain/cash/entities/estado_turno_caja.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/domain/cash/entities/resumen_caja.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';
import 'package:pos/presentation/cash/pages/cash_page.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';

void main() {
  final now = DateTime.utc(2026, 1, 1, 20);

  testWidgets('cash page shows shift, pending account and close action', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final shift = TurnoCaja(
      id: 1,
      abiertoPorUsuarioId: 1,
      responsableNombre: 'Administrador',
      estado: EstadoTurnoCaja.abierto,
      montoApertura: 5000,
      montoCierre: null,
      abiertoEn: now,
      cerradoEn: null,
    );
    final summary = ResumenCaja(
      turno: shift,
      efectivoEsperado: 6000,
      porMetodo: {MetodoPago.efectivo: 1000, MetodoPago.qr: 2000},
      tiempoCobrado: 3000,
      productosCobrados: 0,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentShiftProvider.overrideWith((ref) => shift),
          cashSummaryProvider.overrideWith((ref, shiftId) => summary),
          pendingAccountsProvider.overrideWith(
            (ref) => [
              CuentaPendiente(
                cuentaId: 7,
                sesionJuegoId: 3,
                mesaNombre: 'Mesa 1',
                total: 3000,
                pagado: 1000,
              ),
            ],
          ),
          cashPaymentsProvider.overrideWith(
            (ref, shiftId) => [
              Pago(
                id: 1,
                turnoCajaId: 1,
                cuentaId: 7,
                ventaId: null,
                metodo: MetodoPago.efectivo,
                monto: 1000,
                referencia: null,
                pagadoEn: now,
                creadoPorUsuarioId: 1,
              ),
            ],
          ),
          cashMovementsProvider.overrideWith(
            (ref, shiftId) => [
              MovimientoCaja(
                id: 1,
                turnoCajaId: 1,
                tipo: TipoMovimientoCaja.ingreso,
                monto: 1000,
                motivo: 'Pago de cuenta #7',
                cuentaId: 7,
                ventaId: null,
                usuarioId: 1,
                creadoEn: now,
              ),
            ],
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: CashPage()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('CAJA'), findsOneWidget);
    expect(find.text('Cerrar turno'), findsOneWidget);
    expect(find.text('Cuentas pendientes'.toUpperCase()), findsOneWidget);
    expect(find.text('Cobrar'), findsOneWidget);
    expect(find.text('Mesa 1'), findsOneWidget);

    tester.view.physicalSize = const Size(390, 844);
    await tester.pump();
    expect(find.text('CAJA'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
