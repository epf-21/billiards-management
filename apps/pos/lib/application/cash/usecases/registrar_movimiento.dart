import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';
import 'package:pos/domain/cash/rules/cash_rules.dart';

class RegistrarMovimiento {
  const RegistrarMovimiento(this._repository);

  final CashRepository _repository;

  Future<MovimientoCaja> call({
    required int userId,
    required TipoMovimientoCaja tipo,
    required int amountCents,
    required String motivo,
    required DateTime at,
    int? cuentaId,
    int? ventaId,
  }) {
    if (tipo == TipoMovimientoCaja.devolucion &&
        (cuentaId == null) == (ventaId == null)) {
      throw const ValidationError(
        'La devolución requiere una cuenta o una venta.',
      );
    }
    CashRules.validateAmount(amountCents);
    return _repository.registerMovement(
      RegisterMovementData(
        userId: userId,
        tipo: tipo,
        amountCents: amountCents,
        motivo: motivo,
        cuentaId: cuentaId,
        ventaId: ventaId,
        at: at,
      ),
    );
  }
}
