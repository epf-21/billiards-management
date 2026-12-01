import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/theme/app_theme.dart';
import 'package:pos/presentation/history/widgets/date_range_dialog.dart';

void main() {
  testWidgets('selects start and end dates and applies the range', (
    tester,
  ) async {
    DateTimeRange? result;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () async {
                  result = await DateRangeDialog.show(
                    context,
                    initialRange: DateTimeRange(
                      start: DateTime(2026, 1, 1),
                      end: DateTime(2026, 1, 1),
                    ),
                    firstDate: DateTime(2026, 1, 1),
                    lastDate: DateTime(2026, 1, 31),
                  );
                },
                child: const Text('Abrir'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    expect(find.text('ELEGIR FECHAS'), findsOneWidget);

    await tester.tap(find.text('5'));
    await tester.pump();
    expect(find.text('Aplicar'), findsOneWidget);

    await tester.tap(find.text('10'));
    await tester.pump();
    await tester.tap(find.text('Aplicar'));
    await tester.pumpAndSettle();

    expect(result?.start, DateTime(2026, 1, 5));
    expect(result?.end, DateTime(2026, 1, 10));
  });
}
