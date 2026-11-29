import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/sales/usecases/anular_venta.dart';
import 'package:pos/application/sales/usecases/crear_venta.dart';
import 'package:pos/application/sales/usecases/listar_ventas.dart';
import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/repositories/sale_repository.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/infrastructure/sales/repositories/sale_repository_impl.dart';

final saleRepositoryProvider = Provider<SaleRepository>((ref) {
  final database = ref.watch(databaseProvider).requireValue;
  return SaleRepositoryImpl(database);
});

final recentSalesProvider = FutureProvider<List<Venta>>((ref) {
  return ListarVentas(ref.watch(saleRepositoryProvider))();
});

final pendingSalesProvider = FutureProvider((ref) {
  return ref.watch(saleRepositoryProvider).pending();
});

final crearVentaProvider = Provider<CrearVenta>((ref) {
  return CrearVenta(ref.watch(saleRepositoryProvider));
});

final anularVentaProvider = Provider<AnularVenta>((ref) {
  return AnularVenta(ref.watch(saleRepositoryProvider));
});
