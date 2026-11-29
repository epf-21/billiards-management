import 'package:pos/core/config/app_config.dart';

class Money implements Comparable<Money> {
  const Money(this.cents);

  const Money.zero() : cents = 0;

  final int cents;

  bool get isZero => cents == 0;
  bool get isNegative => cents < 0;

  Money operator +(Money other) => Money(cents + other.cents);
  Money operator -(Money other) => Money(cents - other.cents);
  Money operator *(int multiplier) => Money(cents * multiplier);
  Money operator -() => Money(-cents);

  static Money? tryParse(String input) {
    final normalized = input.trim().replaceAll(',', '.');
    final match = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(normalized);
    if (match == null) return null;
    final units = int.parse(match.group(1)!);
    final fractionText = (match.group(2) ?? '').padRight(2, '0');
    final fraction = int.parse(fractionText);
    return Money(units * 100 + fraction);
  }

  String get formatted => AppConfig.formatMoney(cents);

  @override
  int compareTo(Money other) => cents.compareTo(other.cents);

  @override
  bool operator ==(Object other) => other is Money && other.cents == cents;

  @override
  int get hashCode => cents.hashCode;

  @override
  String toString() => 'Money($cents)';
}
