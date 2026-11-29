import 'package:pos/domain/cash/entities/cierre_caja.dart';
import 'package:pos/domain/cash/entities/cuenta_pendiente.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/domain/cash/entities/resumen_caja.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';

class OpenShiftData {
  const OpenShiftData({
    required this.userId,
    required this.responsableNombre,
    required this.openingCents,
    required this.at,
  });

  final int userId;
  final String? responsableNombre;
  final int openingCents;
  final DateTime at;
}

class CloseShiftData {
  const CloseShiftData({
    required this.shiftId,
    required this.countedCents,
    required this.at,
  });

  final int shiftId;
  final int countedCents;
  final DateTime at;
}

class RegisterPaymentData {
  const RegisterPaymentData({
    required this.userId,
    required this.cuentaId,
    required this.ventaId,
    required this.metodo,
    required this.amountCents,
    required this.referencia,
    required this.at,
  });

  final int userId;
  final int? cuentaId;
  final int? ventaId;
  final MetodoPago metodo;
  final int amountCents;
  final String? referencia;
  final DateTime at;
}

class RegisterMovementData {
  const RegisterMovementData({
    required this.userId,
    required this.tipo,
    required this.amountCents,
    required this.motivo,
    required this.cuentaId,
    required this.ventaId,
    required this.at,
  });

  final int userId;
  final TipoMovimientoCaja tipo;
  final int amountCents;
  final String motivo;
  final int? cuentaId;
  final int? ventaId;
  final DateTime at;
}

abstract interface class CashRepository {
  Future<TurnoCaja?> currentShift();
  Future<TurnoCaja> openShift(OpenShiftData data);
  Future<CierreCaja> closeShift(CloseShiftData data);
  Future<ResumenCaja> summary(int shiftId);
  Future<List<CuentaPendiente>> pendingAccounts();
  Future<List<Pago>> payments(int shiftId);
  Future<List<MovimientoCaja>> movements(int shiftId);
  Future<Pago> registerPayment(RegisterPaymentData data);
  Future<MovimientoCaja> registerMovement(RegisterMovementData data);
}
