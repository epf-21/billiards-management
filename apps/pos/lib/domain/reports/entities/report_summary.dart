class ReportHour {
  const ReportHour({required this.hour, required this.amountCents});

  final int hour;
  final int amountCents;
}

class ReportProduct {
  const ReportProduct({
    required this.name,
    required this.quantity,
    required this.amountCents,
  });

  final String name;
  final int quantity;
  final int amountCents;
}

class ReportSummary {
  const ReportSummary({
    required this.totalCents,
    required this.timeCents,
    required this.productCents,
    required this.discountsCents,
    required this.cashCents,
    required this.qrCents,
    required this.transferCents,
    required this.ticketsCount,
    required this.hours,
    required this.products,
  });

  final int totalCents;
  final int timeCents;
  final int productCents;
  final int discountsCents;
  final int cashCents;
  final int qrCents;
  final int transferCents;
  final int ticketsCount;
  final List<ReportHour> hours;
  final List<ReportProduct> products;

  int get averageTicketCents =>
      ticketsCount == 0 ? 0 : totalCents ~/ ticketsCount;
}
