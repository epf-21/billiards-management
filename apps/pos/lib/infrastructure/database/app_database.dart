import 'package:drift/drift.dart';
import 'package:pos/core/config/app_config.dart';
import 'package:pos/infrastructure/database/database_connection.dart';
import 'package:pos/infrastructure/database/database_diagnostics.dart';
import 'package:pos/infrastructure/database/tables/access_tables.dart';
import 'package:pos/infrastructure/database/tables/cash_tables.dart';
import 'package:pos/infrastructure/database/tables/catalog_tables.dart';
import 'package:pos/infrastructure/database/tables/inventory_tables.dart';
import 'package:pos/infrastructure/database/tables/sales_tables.dart';
import 'package:pos/infrastructure/database/tables/session_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Users,
    ProductCategories,
    Products,
    Rates,
    BilliardTables,
    GameSessions,
    SessionPauses,
    TableChanges,
    CashShifts,
    Accounts,
    AccountDiscounts,
    Sales,
    SaleItems,
    Payments,
    CashMovements,
    InventoryMovements,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  factory AppDatabase.local() => AppDatabase(openLocalDatabaseConnection());

  factory AppDatabase.inMemory() =>
      AppDatabase(openInMemoryDatabaseConnection());

  @override
  int get schemaVersion => AppConfig.schemaVersion;

  Future<DatabaseDiagnostics> diagnostics(String path) async {
    final userVersionRows = await customSelect('PRAGMA user_version').get();
    final tableRows = await customSelect(
      "SELECT name FROM sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%' AND name NOT LIKE '_drift_%' ORDER BY name",
    ).get();

    final names = tableRows
        .map((row) => row.read<String>('name'))
        .toList(growable: false);

    return DatabaseDiagnostics(
      path: path,
      schemaVersion: schemaVersion,
      userVersion: userVersionRows.isEmpty
          ? 0
          : userVersionRows.first.read<int>('user_version'),
      tableCount: names.length,
      tableNames: names,
    );
  }
}
