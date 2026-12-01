import 'package:pos/domain/history/entities/history_filter.dart';
import 'package:pos/domain/history/entities/history_result.dart';
import 'package:pos/domain/history/repositories/history_repository.dart';

class CargarHistorial {
  const CargarHistorial(this._repository);

  final HistoryRepository _repository;

  Future<HistoryResult> call(HistoryFilter filter) {
    return _repository.load(filter);
  }
}
