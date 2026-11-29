import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';

class ListarUsuarios {
  const ListarUsuarios(this._repository);

  final AuthRepository _repository;

  Future<List<Usuario>> call() => _repository.list();
}
