import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/rules/cash_rules.dart';

void main() {
  test('expected cash adds signed movements', () {
    expect(
      CashRules.expectedCash(openingCents: 5000, deltas: [1000, -500]),
      5500,
    );
  });

  test('difference compares counted against expected', () {
    expect(CashRules.difference(expectedCents: 5500, countedCents: 5400), -100);
  });

  test('payment cannot exceed the balance', () {
    expect(
      () => CashRules.validatePayment(amountCents: 101, saldo: 100),
      throwsA(isA<ValidationError>()),
    );
    expect(
      () => CashRules.validatePayment(amountCents: 100, saldo: 100),
      returnsNormally,
    );
  });
}
