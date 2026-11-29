import 'package:pos/domain/auth/entities/auth_user.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/infrastructure/auth/drift/usuario_dao.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dao);

  final UsuarioDao _dao;

  @override
  Future<AuthUser?> findByUsername(String username) async {
    final row = await _dao.findByUsername(username);
    if (row == null) return null;
    return AuthUser(usuario: _dao.toDomain(row), hashAcceso: row.hashAcceso);
  }

  @override
  Future<AuthUser?> findAuthById(int id) async {
    final row = await _dao.findById(id);
    if (row == null) return null;
    return AuthUser(usuario: _dao.toDomain(row), hashAcceso: row.hashAcceso);
  }

  @override
  Future<Usuario?> findById(int id) async {
    final row = await _dao.findById(id);
    return row == null ? null : _dao.toDomain(row);
  }

  @override
  Future<List<Usuario>> list() async {
    final rows = await _dao.list();
    return rows.map(_dao.toDomain).toList(growable: false);
  }

  @override
  Future<int> create(NuevoUsuario user, String hashAcceso) {
    return _dao.create(user, hashAcceso);
  }

  @override
  Future<void> update(CambiosUsuario user) => _dao.update(user);

  @override
  Future<void> updatePassword(int id, String hashAcceso) {
    return _dao.updatePassword(id, hashAcceso);
  }

  @override
  Future<int> countActiveAdmins() => _dao.countActiveAdmins();

  @override
  Future<bool> usernameExists(String username, {int? excludingId}) {
    return _dao.usernameExists(username, excludingId: excludingId);
  }
}
