import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';

class ListarMesas {
  const ListarMesas(this._repository);
  final CatalogRepository _repository;
  Future<List<Mesa>> call() => _repository.listMesas();
}
