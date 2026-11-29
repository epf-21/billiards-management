import 'package:pos/domain/cash/entities/turno_caja.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';

class AbrirTurno {
  const AbrirTurno(this._repository);

  final CashRepository _repository;

  Future<TurnoCaja> call({
    required int userId,
    required String? responsableNombre,
    required int openingCents,
    required DateTime at,
  }) {
    return _repository.openShift(
      OpenShiftData(
        userId: userId,
        responsableNombre: responsableNombre,
        openingCents: openingCents,
        at: at,
      ),
    );
  }
}
