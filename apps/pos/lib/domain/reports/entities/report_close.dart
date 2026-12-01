import 'package:pos/domain/reports/entities/report_shift.dart';

class ReportClose {
  const ReportClose({
    required this.shift,
    required this.openingCents,
    required this.incomeCents,
    required this.withdrawalCents,
    required this.expenseCents,
    required this.refundCents,
    required this.expectedCents,
    required this.countedCents,
    required this.differenceCents,
    required this.cashCents,
    required this.qrCents,
    required this.transferCents,
    required this.timeCents,
    required this.productCents,
  });

  final ReportShift shift;
  final int openingCents;
  final int incomeCents;
  final int withdrawalCents;
  final int expenseCents;
  final int refundCents;
  final int expectedCents;
  final int? countedCents;
  final int? differenceCents;
  final int cashCents;
  final int qrCents;
  final int transferCents;
  final int timeCents;
  final int productCents;
}
