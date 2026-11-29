import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/cash/usecases/abrir_turno.dart';
import 'package:pos/application/cash/usecases/calcular_cierre.dart';
import 'package:pos/application/cash/usecases/cerrar_turno.dart';
import 'package:pos/application/cash/usecases/registrar_movimiento.dart';
import 'package:pos/application/cash/usecases/registrar_pago.dart';
import 'package:pos/domain/cash/entities/cuenta_pendiente.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/domain/cash/entities/resumen_caja.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';
import 'package:pos/infrastructure/cash/repositories/cash_repository_impl.dart';
import 'package:pos/infrastructure/database/database_providers.dart';

final cashRepositoryProvider = Provider<CashRepository>((ref) {
  final database = ref.watch(databaseProvider).requireValue;
  return CashRepositoryImpl(database);
});

final currentShiftProvider = FutureProvider<TurnoCaja?>((ref) {
  return ref.watch(cashRepositoryProvider).currentShift();
});

final cashSummaryProvider = FutureProvider.family<ResumenCaja, int>((
  ref,
  shiftId,
) {
  return ref.watch(cashRepositoryProvider).summary(shiftId);
});

final cashPaymentsProvider = FutureProvider.family<List<Pago>, int>((
  ref,
  shiftId,
) {
  return ref.watch(cashRepositoryProvider).payments(shiftId);
});

final cashMovementsProvider = FutureProvider.family<List<MovimientoCaja>, int>((
  ref,
  shiftId,
) {
  return ref.watch(cashRepositoryProvider).movements(shiftId);
});

final pendingAccountsProvider = FutureProvider<List<CuentaPendiente>>((ref) {
  return ref.watch(cashRepositoryProvider).pendingAccounts();
});

final abrirTurnoProvider = Provider<AbrirTurno>((ref) {
  return AbrirTurno(ref.watch(cashRepositoryProvider));
});

final cerrarTurnoProvider = Provider<CerrarTurno>((ref) {
  return CerrarTurno(ref.watch(cashRepositoryProvider));
});

final calcularCierreProvider = Provider<CalcularCierre>((ref) {
  return CalcularCierre(ref.watch(cashRepositoryProvider));
});

final registrarPagoProvider = Provider<RegistrarPago>((ref) {
  return RegistrarPago(ref.watch(cashRepositoryProvider));
});

final registrarMovimientoProvider = Provider<RegistrarMovimiento>((ref) {
  return RegistrarMovimiento(ref.watch(cashRepositoryProvider));
});
