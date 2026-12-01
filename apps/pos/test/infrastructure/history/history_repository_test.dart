import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/domain/history/entities/history_filter.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/history/repositories/history_repository_impl.dart';

void main() {
  late AppDatabase database;
  late HistoryRepositoryImpl history;
  late int adminId;
  late int cashierId;
  final createdAt = DateTime(2026, 1, 1, 12);

  setUp(() async {
    database = AppDatabase.inMemory();
    history = HistoryRepositoryImpl(database);
    adminId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Administrador',
            usuario: 'admin',
            hashAcceso: 'hash',
          ),
        );
    cashierId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Cajero Uno',
            usuario: 'cajero',
            hashAcceso: 'hash',
          ),
        );
    final categoryId = await database
        .into(database.productCategories)
        .insert(ProductCategoriesCompanion.insert(nombre: 'Bebidas'));
    final productId = await database
        .into(database.products)
        .insert(
          ProductsCompanion.insert(
            categoriaId: categoryId,
            nombre: 'Coca-Cola',
            precio: 300,
            stock: const Value(10),
          ),
        );
    final rateId = await database
        .into(database.rates)
        .insert(RatesCompanion.insert(nombre: 'Estándar', precioHora: 1500));
    final table1 = await database
        .into(database.billiardTables)
        .insert(
          BilliardTablesCompanion.insert(tarifaId: rateId, nombre: 'Mesa 1'),
        );
    final table2 = await database
        .into(database.billiardTables)
        .insert(
          BilliardTablesCompanion.insert(tarifaId: rateId, nombre: 'Mesa 2'),
        );

    final saleCashier = await database
        .into(database.sales)
        .insert(
          SalesCompanion.insert(
            montoTotal: 600,
            estado: const Value('pagada'),
            creadoPorUsuarioId: cashierId,
            creadoEn: Value(createdAt),
          ),
        );
    await database
        .into(database.saleItems)
        .insert(
          SaleItemsCompanion.insert(
            ventaId: saleCashier,
            productoId: productId,
            nombreProducto: 'Coca-Cola',
            cantidad: 2,
            precioUnitario: 300,
            subtotal: 600,
          ),
        );
    final saleAdmin = await database
        .into(database.sales)
        .insert(
          SalesCompanion.insert(
            montoTotal: 300,
            estado: const Value('pendiente'),
            creadoPorUsuarioId: adminId,
            creadoEn: Value(createdAt.add(const Duration(minutes: 5))),
          ),
        );
    await database
        .into(database.saleItems)
        .insert(
          SaleItemsCompanion.insert(
            ventaId: saleAdmin,
            productoId: productId,
            nombreProducto: 'Coca-Cola',
            cantidad: 1,
            precioUnitario: 300,
            subtotal: 300,
          ),
        );

    final sessionCashier = await database
        .into(database.gameSessions)
        .insert(
          GameSessionsCompanion.insert(
            mesaId: table1,
            tarifaId: rateId,
            precioHora: 1500,
            abiertaPorUsuarioId: cashierId,
            estado: const Value('finalizada'),
            iniciadaEn: createdAt.subtract(const Duration(hours: 1)),
            finalizadaEn: Value(createdAt),
          ),
        );
    await database
        .into(database.accounts)
        .insert(
          AccountsCompanion.insert(
            sesionJuegoId: sessionCashier,
            montoTiempo: 500,
            montoTotal: 500,
            estado: const Value('pagada'),
            creadoEn: Value(createdAt),
          ),
        );
    final sessionAdmin = await database
        .into(database.gameSessions)
        .insert(
          GameSessionsCompanion.insert(
            mesaId: table2,
            tarifaId: rateId,
            precioHora: 1500,
            abiertaPorUsuarioId: adminId,
            estado: const Value('finalizada'),
            iniciadaEn: createdAt.subtract(const Duration(minutes: 30)),
            finalizadaEn: Value(createdAt),
          ),
        );
    await database
        .into(database.accounts)
        .insert(
          AccountsCompanion.insert(
            sesionJuegoId: sessionAdmin,
            montoTiempo: 700,
            montoTotal: 700,
            estado: const Value('pendiente'),
            creadoEn: Value(createdAt),
          ),
        );
  });

  tearDown(() => database.close());

  test('cashier sees only their sales and table sessions', () async {
    final result = await history.load(
      HistoryFilter(
        from: DateTime(2026, 1, 1),
        to: DateTime(2026, 1, 1),
        userId: cashierId,
      ),
    );
    expect(result.sales, hasLength(1));
    expect(result.sales.single.cajero, 'Cajero Uno');
    expect(result.sessions, hasLength(1));
    expect(result.sessions.single.mesa, 'Mesa 1');
    expect(result.sessions.single.montoCuenta, 500);
  });

  test('admin sees the whole establishment history', () async {
    final result = await history.load(
      HistoryFilter(from: DateTime(2026, 1, 1), to: DateTime(2026, 1, 1)),
    );
    expect(result.sales, hasLength(2));
    expect(result.sessions, hasLength(2));
  });

  test('date range and search filter both sections', () async {
    final empty = await history.load(
      HistoryFilter(from: DateTime(2026, 1, 2), to: DateTime(2026, 1, 2)),
    );
    expect(empty.sales, isEmpty);
    expect(empty.sessions, isEmpty);

    final productSearch = await history.load(
      HistoryFilter(
        from: DateTime(2026, 1, 1),
        to: DateTime(2026, 1, 1),
        query: 'coca',
      ),
    );
    expect(productSearch.sales, hasLength(2));

    final tableSearch = await history.load(
      HistoryFilter(
        from: DateTime(2026, 1, 1),
        to: DateTime(2026, 1, 1),
        query: 'mesa 2',
      ),
    );
    expect(tableSearch.sessions, hasLength(1));
    expect(tableSearch.sessions.single.cajero, 'Administrador');
  });
}
