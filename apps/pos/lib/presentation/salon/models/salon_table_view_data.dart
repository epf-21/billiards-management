enum SalonTableStatus { free, busy, reserved, maintenance }

class SalonTableViewData {
  const SalonTableViewData({
    required this.id,
    required this.name,
    required this.status,
    required this.rate,
    required this.rateName,
    required this.primary,
    required this.secondary,
    this.total,
    this.reservationName,
    this.reservationTime,
    this.duration = '00:00:00',
  });

  final int id;
  final String name;
  final SalonTableStatus status;
  final int rate;
  final String rateName;
  final String primary;
  final String secondary;
  final String? total;
  final String? reservationName;
  final String? reservationTime;
  final String duration;
}
