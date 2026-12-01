import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/theme/app_theme.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';
import 'package:pos/presentation/sessions/widgets/live_session_panel.dart';

void main() {
  testWidgets('active session panel layout', (tester) async {
    tester.view.physicalSize = const Size(520, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final now = DateTime.utc(2026, 1, 1, 20, 30);
    final start = now.subtract(const Duration(minutes: 30));
    final table = Mesa(
      id: 1,
      tarifaId: 1,
      nombre: 'Mesa 1',
      estado: EstadoMesa.ocupada,
      activa: true,
      creadoEn: start,
      actualizadoEn: start,
    );
    final rate = Tarifa(
      id: 1,
      nombre: 'Estándar',
      precioHora: 1500,
      activa: true,
      creadoEn: start,
      actualizadoEn: start,
    );
    final session = SesionJuego(
      id: 1,
      mesaId: 1,
      tarifaId: 1,
      precioHora: 1500,
      abiertaPorUsuarioId: 1,
      modalidad: ModalidadSesion.libre,
      minutosContratados: null,
      estado: EstadoSesion.activa,
      iniciadaEn: start,
      finalizadaEn: null,
      notas: null,
      creadoEn: start,
      actualizadoEn: start,
    );
    final detail = SesionDetalle(
      sesion: session,
      pausas: const [],
      cambios: const [],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          backgroundColor: AppColorsForTest.paper,
          body: Center(
            child: SizedBox(
              width: 404,
              child: LiveSessionPanel(
                table: table,
                rate: rate,
                detail: detail,
                quote: Pricing.quote(detail, now),
                onStart: () {},
                onPause: () {},
                onResume: () {},
                onChangeTable: () {},
                onFinish: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(
      find.text(
        'La cuenta cobra solo tiempo. El descuento por tarjeta o manual se elige al finalizar.',
      ),
      findsNothing,
    );
    expect(find.text('Descuento'), findsNothing);
    expect(find.text('Finalizar cuenta'), findsOneWidget);
  });
}

abstract final class AppColorsForTest {
  static const paper = Color(0xFFF5ECDC);
}
