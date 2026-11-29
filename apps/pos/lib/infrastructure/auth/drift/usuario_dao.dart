import 'package:drift/drift.dart';
import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class UsuarioDao {
  const UsuarioDao(this._database);

  final AppDatabase _database;

  Future<User?> findByUsername(String username) {
    final query = _database.select(_database.users)
      ..where((table) => table.usuario.equals(username));
    return query.getSingleOrNull();
  }

  Future<User?> findById(int id) {
    final query = _database.select(_database.users)
      ..where((table) => table.id.equals(id));
    return query.getSingleOrNull();
  }

  Future<List<User>> list() {
    final query = _database.select(_database.users)
      ..orderBy([(table) => OrderingTerm.asc(table.nombre)]);
    return query.get();
  }

  Future<int> create(NuevoUsuario user, String hashAcceso) {
    return _database
        .into(_database.users)
        .insert(
          UsersCompanion.insert(
            nombre: user.nombre,
            usuario: user.usuario,
            hashAcceso: hashAcceso,
            rol: Value(user.rol.dbValue),
          ),
        );
  }

  Future<void> update(CambiosUsuario user) {
    final query = _database.update(_database.users)
      ..where((table) => table.id.equals(user.id));
    return query.write(
      UsersCompanion(
        nombre: Value(user.nombre),
        usuario: Value(user.usuario),
        rol: Value(user.rol.dbValue),
        activo: Value(user.activo),
        actualizadoEn: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> updatePassword(int id, String hashAcceso) {
    final query = _database.update(_database.users)
      ..where((table) => table.id.equals(id));
    return query.write(
      UsersCompanion(
        hashAcceso: Value(hashAcceso),
        actualizadoEn: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<int> countActiveAdmins() async {
    final count = _database.users.id.count();
    final query = _database.selectOnly(_database.users)
      ..addColumns([count])
      ..where(
        _database.users.rol.equals(RolUsuario.administrador.dbValue) &
            _database.users.activo.equals(true),
      );
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  Future<bool> usernameExists(String username, {int? excludingId}) async {
    final query = _database.select(_database.users)
      ..where((table) {
        final normalized = table.usuario.equals(username);
        if (excludingId == null) return normalized;
        return normalized & table.id.equals(excludingId).not();
      })
      ..limit(1);
    return (await query.get()).isNotEmpty;
  }

  Usuario toDomain(User row) {
    return Usuario(
      id: row.id,
      nombre: row.nombre,
      usuario: row.usuario,
      rol: RolUsuario.fromDb(row.rol),
      activo: row.activo,
      creadoEn: row.creadoEn,
      actualizadoEn: row.actualizadoEn,
    );
  }
}
