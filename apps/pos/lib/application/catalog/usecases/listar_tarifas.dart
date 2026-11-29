import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';

class ListarTarifas {
  const ListarTarifas(this._repository);
  final CatalogRepository _repository;
  Future<List<Tarifa>> call() => _repository.listTarifas();
}
