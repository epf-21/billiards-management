import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/app.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';

void main() {
  testWidgets('app starts on the local login', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWith((ref) async {
            final database = AppDatabase.inMemory();
            ref.onDispose(() => database.close());
            return database;
          }),
          appBootstrapProvider.overrideWith((ref) async {
            await ref.watch(databaseProvider.future);
          }),
        ],
        child: const App(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('INICIAR SESIÓN'), findsOneWidget);
    expect(find.text('Usuario local'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
  });
}
