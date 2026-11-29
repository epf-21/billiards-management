import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/repositories/cash_repository.dart';
import 'package:pos/domain/sales/entities/estado_venta.dart';
import 'package:pos/domain/sales/entities/linea_venta.dart';
import 'package:pos/domain/sales/repositories/sale_repository.dart';
import 'package:pos/infrastructure/cash/repositories/cash_repository_impl.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/sales/repositories/sale_repository_impl.dart';

void main() {
  late AppDatabase database;
  late SaleRepositoryImpl sales;
  late CashRepositoryImpl cash;
  late int userId;
  late int productId;
  final start = DateTime.utc(2026, 1, 1, 20);

  setUp(() async {
    database = AppDatabase.inMemory();
    sales = SaleRepositoryImpl(database);
    cash = CashRepositoryImpl(database);
    userId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Cajero',
            usuario: 'cajero',
            hashAcceso: 'hash',
          ),
        );
    final categoryId = await database
        .into(database.productCategories)
        .insert(ProductCategoriesCompanion.insert(nombre: 'Bebidas'));
    productId = await database
        .into(database.products)
        .insert(
          ProductsCompanion.insert(
            categoriaId: categoryId,
            nombre: 'Coca-Cola',
            precio: 300,
            stock: const Value(5),
          ),
        );
  });

  tearDown(() => database.close());

  test('creates a sale, snapshots prices and discounts stock', () async {
    final sale = await sales.create(
      CreateSaleData(
        userId: userId,
        lines: const [LineaVenta(productoId: 1, cantidad: 2)],
        notes: null,
        at: start,
      ),
    );

    expect(sale.montoTotal, 600);
    expect(sale.estado, EstadoVenta.pendiente);
    expect(sale.items.single.nombreProducto, 'Coca-Cola');
    expect(sale.items.single.precioUnitario, 300);
    expect(sale.items.single.cantidad, 2);

    final product = await (database.select(
      database.products,
    )..where((table) => table.id.equals(productId))).getSingle();
    expect(product.stock, 3);
  });

  test('groups repeated products and rejects insufficient stock', () async {
    final sale = await sales.create(
      CreateSaleData(
        userId: userId,
        lines: [
          LineaVenta(productoId: productId, cantidad: 1),
          LineaVenta(productoId: productId, cantidad: 1),
        ],
        notes: null,
        at: start,
      ),
    );
    expect(sale.items.length, 1);
    expect(sale.items.single.cantidad, 2);

    await expectLater(
      sales.create(
        CreateSaleData(
          userId: userId,
          lines: [LineaVenta(productoId: productId, cantidad: 4)],
          notes: null,
          at: start,
        ),
      ),
      throwsA(isA<ConflictError>()),
    );
  });

  test('pays a sale and cancellation restores stock and cash', () async {
    final sale = await sales.create(
      CreateSaleData(
        userId: userId,
        lines: [LineaVenta(productoId: productId, cantidad: 2)],
        notes: null,
        at: start,
      ),
    );
    final shift = await cash.openShift(
      OpenShiftData(
        userId: userId,
        responsableNombre: null,
        openingCents: 0,
        at: start,
      ),
    );
    await cash.registerPayment(
      RegisterPaymentData(
        userId: userId,
        cuentaId: null,
        ventaId: sale.id,
        metodo: MetodoPago.efectivo,
        amountCents: 600,
        referencia: null,
        at: start,
      ),
    );
    expect(await sales.pending(), isEmpty);
    final summary = await cash.summary(shift.id);
    expect(summary.productosCobrados, 600);
    expect(summary.efectivoEsperado, 600);

    final cancelled = await sales.cancel(
      CancelSaleData(
        saleId: sale.id,
        userId: userId,
        reason: 'Error de cobro',
        at: start.add(const Duration(minutes: 1)),
      ),
    );
    expect(cancelled.estado, EstadoVenta.anulada);
    final product = await (database.select(
      database.products,
    )..where((table) => table.id.equals(productId))).getSingle();
    expect(product.stock, 5);
    final after = await cash.summary(shift.id);
    expect(after.productosCobrados, 600);
    expect(after.efectivoEsperado, 0);
  });
}
