import 'package:flutter_test/flutter_test.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('schema v1 creates the 16 local tables', () async {
    final database = AppDatabase.inMemory();
    addTearDown(database.close);

    final diagnostics = await database.diagnostics(':memory:');

    expect(diagnostics.schemaVersion, 1);
    expect(diagnostics.userVersion, 1);
    expect(diagnostics.tableCount, 16);
    expect(diagnostics.tableNames, contains('usuarios'));
    expect(diagnostics.tableNames, contains('descuentos_cuenta'));
    expect(diagnostics.tableNames, contains('movimientos_inventario'));
  });

  test('catalog rows persist in memory', () async {
    final database = AppDatabase.inMemory();
    addTearDown(database.close);

    final rateId = await database
        .into(database.rates)
        .insert(
          RatesCompanion.insert(nombre: 'Mesa estándar', precioHora: 1500),
        );

    final rate = await (database.select(
      database.rates,
    )..where((table) => table.id.equals(rateId))).getSingle();

    expect(rate.nombre, 'Mesa estándar');
    expect(rate.precioHora, 1500);
  });

  test('foreign keys reject orphan products', () async {
    final database = AppDatabase.inMemory();
    addTearDown(database.close);

    await expectLater(
      database
          .into(database.products)
          .insert(
            ProductsCompanion.insert(
              categoriaId: 999,
              nombre: 'Huérfano',
              precio: 100,
            ),
          ),
      throwsA(isA<SqliteException>()),
    );
  });
}
