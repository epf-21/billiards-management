import 'package:pos/domain/reports/entities/report_close.dart';
import 'package:pos/domain/reports/entities/report_filter.dart';
import 'package:pos/domain/reports/entities/report_shift.dart';
import 'package:pos/domain/reports/entities/report_summary.dart';
import 'package:pos/domain/reports/repositories/report_repository.dart';

class CargarReporte {
  const CargarReporte(this._repository);

  final ReportRepository _repository;

  Future<List<ReportShift>> shifts(ReportFilter filter) =>
      _repository.shifts(filter);

  Future<ReportSummary> summary(ReportFilter filter) =>
      _repository.summary(filter);

  Future<ReportClose?> close(int shiftId, {int? userId}) =>
      _repository.close(shiftId, userId: userId);
}
