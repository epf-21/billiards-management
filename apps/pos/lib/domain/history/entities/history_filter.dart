class HistoryFilter {
  const HistoryFilter({
    required this.from,
    required this.to,
    this.query = '',
    this.userId,
  });

  final DateTime from;
  final DateTime to;
  final String query;
  final int? userId;

  DateTime get fromUtc => DateTime(from.year, from.month, from.day).toUtc();

  DateTime get toUtc =>
      DateTime(to.year, to.month, to.day, 23, 59, 59, 999).toUtc();

  HistoryFilter copyWith({
    DateTime? from,
    DateTime? to,
    String? query,
    int? userId,
    bool clearUserId = false,
  }) {
    return HistoryFilter(
      from: from ?? this.from,
      to: to ?? this.to,
      query: query ?? this.query,
      userId: clearUserId ? null : (userId ?? this.userId),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HistoryFilter &&
        other.from == from &&
        other.to == to &&
        other.query == query &&
        other.userId == userId;
  }

  @override
  int get hashCode => Object.hash(from, to, query, userId);
}
