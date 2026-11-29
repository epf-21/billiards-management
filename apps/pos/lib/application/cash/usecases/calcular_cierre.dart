import 'package:pos/domain/cash/entities/resumen_caja.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';

class CalcularCierre {
  const CalcularCierre(this._repository);

  final CashRepository _repository;

  Future<ResumenCaja> call(int shiftId) => _repository.summary(shiftId);
}
