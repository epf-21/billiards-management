class ReportFilter {
  const ReportFilter({
    required this.from,
    required this.to,
    this.shiftId,
    this.userId,
  });

  final DateTime from;
  final DateTime to;
  final int? shiftId;
  final int? userId;

  DateTime get fromUtc => DateTime(from.year, from.month, from.day).toUtc();
  DateTime get toUtc =>
      DateTime(to.year, to.month, to.day, 23, 59, 59, 999).toUtc();

  ReportFilter copyWith({
    DateTime? from,
    DateTime? to,
    int? shiftId,
    bool clearShift = false,
    int? userId,
    bool clearUser = false,
  }) {
    return ReportFilter(
      from: from ?? this.from,
      to: to ?? this.to,
      shiftId: clearShift ? null : (shiftId ?? this.shiftId),
      userId: clearUser ? null : (userId ?? this.userId),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ReportFilter &&
        other.from == from &&
        other.to == to &&
        other.shiftId == shiftId &&
        other.userId == userId;
  }

  @override
  int get hashCode => Object.hash(from, to, shiftId, userId);
}
