import 'package:pos/domain/cash/entities/cierre_caja.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';

class CerrarTurno {
  const CerrarTurno(this._repository);

  final CashRepository _repository;

  Future<CierreCaja> call({
    required int shiftId,
    required int countedCents,
    required DateTime at,
  }) {
    return _repository.closeShift(
      CloseShiftData(
        shiftId: shiftId,
        countedCents: countedCents,
        at: at,
      ),
    );
  }
}
