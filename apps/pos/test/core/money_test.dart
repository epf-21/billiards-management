import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/config/app_config.dart';
import 'package:pos/core/money/money.dart';

void main() {
  test('money operates with integer cents', () {
    const a = Money(1500);
    const b = Money(750);

    expect((a + b).cents, 2250);
    expect((a - b).cents, 750);
    expect((a * 2).cents, 3000);
    expect((-a).cents, -1500);
  });

  test('money formats BOB without floating point', () {
    expect(const Money(1500).formatted, 'Bs 15.00');
    expect(const Money(755).formatted, 'Bs 7.55');
    expect(const Money(-500).formatted, '-Bs 5.00');
  });

  test('app config is local only', () {
    expect(AppConfig.currencyCode, 'BOB');
    expect(AppConfig.timezone, 'America/La_Paz');
    expect(AppConfig.databaseName, 'billiards.sqlite');
  });
}
