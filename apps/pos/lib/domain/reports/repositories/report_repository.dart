import 'package:pos/domain/reports/entities/report_close.dart';
import 'package:pos/domain/reports/entities/report_filter.dart';
import 'package:pos/domain/reports/entities/report_sale.dart';
import 'package:pos/domain/reports/entities/report_shift.dart';
import 'package:pos/domain/reports/entities/report_summary.dart';

abstract interface class ReportRepository {
  Future<List<ReportShift>> shifts(ReportFilter filter);
  Future<ReportSummary> summary(ReportFilter filter);
  Future<ReportClose?> close(int shiftId, {int? userId});
  Future<List<ReportSale>> sales(ReportFilter filter);
}
