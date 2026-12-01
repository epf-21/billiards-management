class ReportSaleItem {
  const ReportSaleItem({
    required this.name,
    required this.quantity,
    required this.unitPriceCents,
    required this.subtotalCents,
  });

  final String name;
  final int quantity;
  final int unitPriceCents;
  final int subtotalCents;
}

class ReportSale {
  const ReportSale({
    required this.id,
    required this.totalCents,
    required this.status,
    required this.cashier,
    required this.createdAt,
    required this.items,
  });

  final int id;
  final int totalCents;
  final String status;
  final String cashier;
  final DateTime createdAt;
  final List<ReportSaleItem> items;
}
