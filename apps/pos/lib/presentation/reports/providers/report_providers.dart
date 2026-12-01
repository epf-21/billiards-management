import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/reports/usecases/cargar_reporte.dart';
import 'package:pos/domain/reports/entities/report_close.dart';
import 'package:pos/domain/reports/entities/report_filter.dart';
import 'package:pos/domain/reports/entities/report_sale.dart';
import 'package:pos/domain/reports/entities/report_shift.dart';
import 'package:pos/domain/reports/entities/report_summary.dart';
import 'package:pos/domain/reports/repositories/report_repository.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/infrastructure/reports/repositories/report_repository_impl.dart';

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  final database = ref.watch(databaseProvider).requireValue;
  return ReportRepositoryImpl(database);
});

final cargarReporteProvider = Provider<CargarReporte>((ref) {
  return CargarReporte(ref.watch(reportRepositoryProvider));
});

final reportShiftsProvider = FutureProvider.autoDispose
    .family<List<ReportShift>, ReportFilter>((ref, filter) {
      return ref.watch(cargarReporteProvider).shifts(filter);
    });

final reportSummaryProvider = FutureProvider.autoDispose
    .family<ReportSummary, ReportFilter>((ref, filter) {
      return ref.watch(cargarReporteProvider).summary(filter);
    });

final reportCloseProvider = FutureProvider.autoDispose
    .family<ReportClose?, ReportFilter>((ref, filter) {
      final shiftId = filter.shiftId;
      if (shiftId == null) return Future<ReportClose?>.value(null);
      return ref
          .watch(cargarReporteProvider)
          .close(shiftId, userId: filter.userId);
    });

final reportSalesProvider = FutureProvider.autoDispose
    .family<List<ReportSale>, ReportFilter>((ref, filter) {
      return ref.watch(reportRepositoryProvider).sales(filter);
    });
