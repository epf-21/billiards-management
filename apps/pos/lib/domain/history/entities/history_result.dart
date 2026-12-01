import 'package:pos/domain/history/entities/history_sale.dart';
import 'package:pos/domain/history/entities/history_session.dart';

class HistoryResult {
  const HistoryResult({required this.sales, required this.sessions});

  final List<HistorySale> sales;
  final List<HistorySession> sessions;
}
