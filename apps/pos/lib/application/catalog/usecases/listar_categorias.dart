import 'package:pos/domain/catalog/entities/categoria_producto.dart';
import 'package:pos/domain/catalog/repositories/catalog_repository.dart';

class ListarCategorias {
  const ListarCategorias(this._repository);
  final CatalogRepository _repository;
  Future<List<CategoriaProducto>> call() => _repository.listCategorias();
}
