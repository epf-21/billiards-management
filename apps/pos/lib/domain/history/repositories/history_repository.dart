import 'package:pos/domain/history/entities/history_filter.dart';
import 'package:pos/domain/history/entities/history_result.dart';

abstract interface class HistoryRepository {
  Future<HistoryResult> load(HistoryFilter filter);
}
