import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/sessions/usecases/cambiar_mesa.dart';
import 'package:pos/application/sessions/usecases/cotizar_sesion.dart';
import 'package:pos/application/sessions/usecases/finalizar_sesion.dart';
import 'package:pos/application/sessions/usecases/iniciar_sesion.dart';
import 'package:pos/application/sessions/usecases/listar_sesiones_abiertas.dart';
import 'package:pos/application/sessions/usecases/pausar_sesion.dart';
import 'package:pos/application/sessions/usecases/reanudar_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/infrastructure/sessions/repositories/session_repository_impl.dart';

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  final database = ref.watch(databaseProvider).requireValue;
  return SessionRepositoryImpl(database);
});

DateTime _now(Ref ref) => ref.watch(clockProvider).now();

final openSessionsProvider = FutureProvider<List<SesionDetalle>>((ref) {
  return ListarSesionesAbiertas(ref.watch(sessionRepositoryProvider))();
});

final iniciarSesionProvider = Provider<IniciarSesion>((ref) {
  return IniciarSesion(
    ref.watch(sessionRepositoryProvider),
    () => _now(ref),
    () async => await ref.watch(cashRepositoryProvider).currentShift() != null,
  );
});

final pausarSesionProvider = Provider<PausarSesion>((ref) {
  return PausarSesion(ref.watch(sessionRepositoryProvider), () => _now(ref));
});

final reanudarSesionProvider = Provider<ReanudarSesion>((ref) {
  return ReanudarSesion(ref.watch(sessionRepositoryProvider), () => _now(ref));
});

final cambiarMesaProvider = Provider<CambiarMesa>((ref) {
  return CambiarMesa(ref.watch(sessionRepositoryProvider), () => _now(ref));
});

final cotizarSesionProvider = Provider<CotizarSesion>((ref) {
  return CotizarSesion(ref.watch(sessionRepositoryProvider), () => _now(ref));
});

final finalizarSesionProvider = Provider<FinalizarSesion>((ref) {
  return FinalizarSesion(ref.watch(sessionRepositoryProvider), () => _now(ref));
});
