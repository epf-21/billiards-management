import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';

class ListarProductos {
  const ListarProductos(this._repository);
  final CatalogRepository _repository;
  Future<List<Producto>> call() => _repository.listProductos();
}
