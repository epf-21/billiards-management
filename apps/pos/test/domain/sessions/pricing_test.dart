import 'package:flutter_test/flutter_test.dart';
import 'package:pos/domain/cash/entities/descuento_cuenta.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/pausa_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';

void main() {
  final start = DateTime.utc(2026, 1, 1, 20);

  SesionJuego session({
    int rate = 1500,
    ModalidadSesion modalidad = ModalidadSesion.libre,
    int? minutosContratados,
  }) {
    return SesionJuego(
      id: 1,
      mesaId: 1,
      tarifaId: 1,
      precioHora: rate,
      abiertaPorUsuarioId: 1,
      modalidad: modalidad,
      minutosContratados: minutosContratados,
      estado: EstadoSesion.activa,
      iniciadaEn: start,
      finalizadaEn: null,
      notas: null,
      creadoEn: start,
      actualizadoEn: start,
    );
  }

  test('30 minutes at 15 Bs/h is 7.50', () {
    final quote = Pricing.quote(
      SesionDetalle(sesion: session(), pausas: const [], cambios: const []),
      start.add(const Duration(minutes: 30)),
    );
    expect(quote.minutes, 30);
    expect(quote.timeCents, 750);
  });

  test('pauses are not charged', () {
    final quote = Pricing.quote(
      SesionDetalle(
        sesion: session(),
        pausas: [
          PausaSesion(
            id: 1,
            sesionJuegoId: 1,
            pausadaEn: start.add(const Duration(minutes: 10)),
            reanudadaEn: start.add(const Duration(minutes: 20)),
          ),
        ],
        cambios: const [],
      ),
      start.add(const Duration(minutes: 40)),
    );
    expect(quote.minutes, 30);
    expect(quote.timeCents, 750);
  });

  test('fixed sessions expose the contracted remaining time', () {
    final fixed = session(
      modalidad: ModalidadSesion.tiempoDefinido,
      minutosContratados: 30,
    );
    final detail = SesionDetalle(
      sesion: fixed,
      pausas: const [],
      cambios: const [],
    );
    expect(Pricing.limitSeconds(fixed), 1800);
    expect(
      Pricing.remainingSeconds(detail, start.add(const Duration(minutes: 20))),
      600,
    );
    expect(
      Pricing.remainingSeconds(detail, start.add(const Duration(minutes: 35))),
      -300,
    );
  });

  test('fixed remaining time ignores pauses', () {
    final fixed = session(
      modalidad: ModalidadSesion.tiempoDefinido,
      minutosContratados: 30,
    );
    final detail = SesionDetalle(
      sesion: fixed,
      pausas: [
        PausaSesion(
          id: 1,
          sesionJuegoId: 1,
          pausadaEn: start.add(const Duration(minutes: 10)),
          reanudadaEn: start.add(const Duration(minutes: 20)),
        ),
      ],
      cambios: const [],
    );
    expect(
      Pricing.remainingSeconds(detail, start.add(const Duration(minutes: 40))),
      0,
    );
  });

  test('discounts cap at one hour and cannot exceed time', () {
    final quote = Pricing.quote(
      SesionDetalle(
        sesion: session(rate: 1500),
        pausas: const [],
        cambios: const [],
      ),
      start.add(const Duration(hours: 2)),
    );
    expect(Pricing.cardDiscountCents(quote), 1500);
    final card = Pricing.cardDiscount(quote);
    expect(card.tipo, TipoDescuentoCuenta.tarjetaHora);
    expect(card.monto, 1500);
    expect(
      () => Pricing.manualDiscount(amountCents: 4000, quote: quote),
      throwsA(anything),
    );
  });
}
