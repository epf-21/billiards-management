import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/clock/clock.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/database/database_connection.dart';
import 'package:pos/infrastructure/database/database_diagnostics.dart';

final clockProvider = Provider<Clock>((ref) => const SystemClock());

final databaseProvider = FutureProvider<AppDatabase>((ref) async {
  final database = AppDatabase.local();
  ref.onDispose(() => database.close());
  await database.customSelect('SELECT 1').get();
  return database;
});

final databaseDiagnosticsProvider = FutureProvider<DatabaseDiagnostics>((
  ref,
) async {
  final database = await ref.watch(databaseProvider.future);
  return database.diagnostics(await localDatabasePath());
});
