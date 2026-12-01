import 'dart:math' as math;

import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/descuento_cuenta.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/pausa_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';

class SessionQuote {
  const SessionQuote({
    required this.minutes,
    required this.seconds,
    required this.timeCents,
    required this.currentRateCents,
  });

  final int minutes;
  final int seconds;
  final int timeCents;
  final int currentRateCents;
}

abstract final class Pricing {
  static int playedSeconds({
    required DateTime start,
    required DateTime end,
    required List<PausaSesion> pauses,
  }) {
    if (!end.isAfter(start)) return 0;
    var seconds = end.difference(start).inSeconds;
    for (final pause in pauses) {
      final pauseStart = pause.pausadaEn.isBefore(start)
          ? start
          : pause.pausadaEn;
      final pauseEnd = pause.reanudadaEn ?? end;
      final effectiveEnd = pauseEnd.isAfter(end) ? end : pauseEnd;
      if (effectiveEnd.isAfter(pauseStart)) {
        seconds -= effectiveEnd.difference(pauseStart).inSeconds;
      }
    }
    return math.max(0, seconds);
  }

  static int playedMinutes({
    required DateTime start,
    required DateTime end,
    required List<PausaSesion> pauses,
  }) {
    return playedSeconds(start: start, end: end, pauses: pauses) ~/ 60;
  }

  static int? limitSeconds(SesionJuego session) {
    if (session.modalidad != ModalidadSesion.tiempoDefinido) return null;
    final minutes = session.minutosContratados;
    if (minutes == null || minutes <= 0) return null;
    return minutes * 60;
  }

  static int remainingSeconds(SesionDetalle detail, DateTime now) {
    final limit = limitSeconds(detail.sesion);
    if (limit == null) return 0;
    return limit - quote(detail, now).seconds;
  }

  static int amountCents({required int rateCents, required int minutes}) {
    if (rateCents <= 0 || minutes <= 0) return 0;
    return ((rateCents * minutes) + 30) ~/ 60;
  }

  static SessionQuote quote(SesionDetalle detail, DateTime now) {
    var numerator = 0;
    var minutes = 0;
    for (final change in detail.cambios) {
      minutes += change.minutosJugados;
      numerator += change.precioHora * change.minutosJugados;
    }

    final lastChangeAt = detail.cambios.isEmpty
        ? detail.sesion.iniciadaEn
        : detail.cambios.last.cambiadaEn;
    final currentSeconds = playedSeconds(
      start: lastChangeAt,
      end: now,
      pauses: detail.pausas,
    );
    final currentMinutes = currentSeconds ~/ 60;
    minutes += currentMinutes;
    numerator += detail.sesion.precioHora * currentMinutes;

    return SessionQuote(
      minutes: minutes,
      seconds: (minutes - currentMinutes) * 60 + currentSeconds,
      timeCents: numerator <= 0 ? 0 : (numerator + 30) ~/ 60,
      currentRateCents: detail.sesion.precioHora,
    );
  }

  static int cardDiscountCents(SessionQuote quote) {
    return math.min(quote.currentRateCents, quote.timeCents);
  }

  static void validateManualDiscount({
    required int amountCents,
    required int timeCents,
  }) {
    if (amountCents <= 0) {
      throw const ValidationError('El descuento debe ser mayor que cero.');
    }
    if (amountCents > timeCents) {
      throw const ValidationError(
        'El descuento supera el tiempo de la cuenta.',
      );
    }
  }

  static DescuentoCuenta cardDiscount(SessionQuote quote) {
    return DescuentoCuenta(
      tipo: TipoDescuentoCuenta.tarjetaHora,
      monto: cardDiscountCents(quote),
      horasDescontadas: 1,
      precioHora: quote.currentRateCents,
    );
  }

  static DescuentoCuenta manualDiscount({
    required int amountCents,
    required SessionQuote quote,
  }) {
    validateManualDiscount(
      amountCents: amountCents,
      timeCents: quote.timeCents,
    );
    return DescuentoCuenta(
      tipo: TipoDescuentoCuenta.entradaManual,
      monto: amountCents,
      horasDescontadas: null,
      precioHora: null,
    );
  }
}
