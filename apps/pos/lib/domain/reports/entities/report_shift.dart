class ReportShift {
  const ReportShift({
    required this.id,
    required this.userId,
    required this.userName,
    required this.state,
    required this.openingCents,
    required this.closingCents,
    required this.openedAt,
    required this.closedAt,
  });

  final int id;
  final int userId;
  final String userName;
  final String state;
  final int openingCents;
  final int? closingCents;
  final DateTime openedAt;
  final DateTime? closedAt;

  bool get isOpen => state == 'abierto';
}
