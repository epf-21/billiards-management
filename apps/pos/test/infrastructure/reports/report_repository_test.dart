import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/domain/reports/entities/report_filter.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/reports/repositories/report_repository_impl.dart';

void main() {
  late AppDatabase database;
  late ReportRepositoryImpl reports;
  late int adminId;
  late int cashierId;
  late int adminShiftId;
  late int cashierShiftId;
  final at = DateTime(2026, 1, 1, 12);

  setUp(() async {
    database = AppDatabase.inMemory();
    reports = ReportRepositoryImpl(database);
    adminId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Admin',
            usuario: 'admin',
            hashAcceso: 'h',
          ),
        );
    cashierId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Cajero',
            usuario: 'cajero',
            hashAcceso: 'h',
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
            stock: const Value(20),
          ),
        );
    adminShiftId = await database
        .into(database.cashShifts)
        .insert(
          CashShiftsCompanion.insert(
            abiertoPorUsuarioId: adminId,
            montoApertura: const Value(5000),
            abiertoEn: Value(at.subtract(const Duration(hours: 1))),
          ),
        );
    cashierShiftId = await database
        .into(database.cashShifts)
        .insert(
          CashShiftsCompanion.insert(
            abiertoPorUsuarioId: cashierId,
            montoApertura: const Value(2000),
            abiertoEn: Value(at.subtract(const Duration(hours: 1))),
          ),
        );
    final adminSale = await database
        .into(database.sales)
        .insert(
          SalesCompanion.insert(
            montoTotal: 600,
            estado: const Value('pagada'),
            creadoPorUsuarioId: adminId,
            creadoEn: Value(at),
          ),
        );
    await database
        .into(database.saleItems)
        .insert(
          SaleItemsCompanion.insert(
            ventaId: adminSale,
            productoId: productId,
            nombreProducto: 'Coca-Cola',
            cantidad: 2,
            precioUnitario: 300,
            subtotal: 600,
          ),
        );
    final cashierSale = await database
        .into(database.sales)
        .insert(
          SalesCompanion.insert(
            montoTotal: 300,
            estado: const Value('pagada'),
            creadoPorUsuarioId: cashierId,
            creadoEn: Value(at),
          ),
        );
    await database
        .into(database.saleItems)
        .insert(
          SaleItemsCompanion.insert(
            ventaId: cashierSale,
            productoId: productId,
            nombreProducto: 'Coca-Cola',
            cantidad: 1,
            precioUnitario: 300,
            subtotal: 300,
          ),
        );
    await database
        .into(database.payments)
        .insert(
          PaymentsCompanion.insert(
            turnoCajaId: adminShiftId,
            ventaId: Value(adminSale),
            metodo: 'efectivo',
            monto: 600,
            pagadoEn: at,
            creadoPorUsuarioId: adminId,
          ),
        );
    await database
        .into(database.payments)
        .insert(
          PaymentsCompanion.insert(
            turnoCajaId: cashierShiftId,
            ventaId: Value(cashierSale),
            metodo: 'qr',
            monto: 300,
            pagadoEn: at,
            creadoPorUsuarioId: cashierId,
          ),
        );
    await database
        .into(database.cashMovements)
        .insert(
          CashMovementsCompanion.insert(
            turnoCajaId: adminShiftId,
            tipo: 'ingreso',
            monto: 600,
            motivo: 'Pago de venta',
            usuarioId: adminId,
            creadoEn: Value(at),
          ),
        );
    await database
        .into(database.cashMovements)
        .insert(
          CashMovementsCompanion.insert(
            turnoCajaId: adminShiftId,
            tipo: 'retiro',
            monto: 100,
            motivo: 'Retiro',
            usuarioId: adminId,
            creadoEn: Value(at),
          ),
        );
  });

  tearDown(() => database.close());

  test('admin sees all payments and payment methods', () async {
    final summary = await reports.summary(
      ReportFilter(from: DateTime(2026, 1, 1), to: DateTime(2026, 1, 1)),
    );
    expect(summary.totalCents, 900);
    expect(summary.productCents, 900);
    expect(summary.cashCents, 600);
    expect(summary.qrCents, 300);
    expect(summary.ticketsCount, 2);
    expect(summary.products.single.quantity, 3);
  });

  test('cashier only sees their shift', () async {
    final filter = ReportFilter(
      from: DateTime(2026, 1, 1),
      to: DateTime(2026, 1, 1),
      userId: cashierId,
    );
    final summary = await reports.summary(filter);
    expect(summary.totalCents, 300);
    expect(summary.qrCents, 300);
    expect(summary.cashCents, 0);
    expect(summary.ticketsCount, 1);
    expect(await reports.shifts(filter), hasLength(1));
  });

  test('close report accounts for withdrawals and access', () async {
    final close = await reports.close(adminShiftId);
    expect(close!.openingCents, 5000);
    expect(close.incomeCents, 600);
    expect(close.withdrawalCents, 100);
    expect(close.expectedCents, 5500);
    expect(close.countedCents, isNull);
    expect(await reports.close(cashierShiftId, userId: adminId), isNull);
  });

  test('tickets include sale items for the selected shift', () async {
    final sales = await reports.sales(
      ReportFilter(
        from: DateTime(2026, 1, 1),
        to: DateTime(2026, 1, 1),
        shiftId: adminShiftId,
      ),
    );
    expect(sales, hasLength(1));
    expect(sales.single.items.single.name, 'Coca-Cola');
    expect(sales.single.items.single.quantity, 2);
  });
}
