import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/repositories/sale_repository.dart';

class ListarVentas {
  const ListarVentas(this._repository);

  final SaleRepository _repository;

  Future<List<Venta>> call({int limit = 20}) {
    return _repository.recent(limit: limit);
  }
}
