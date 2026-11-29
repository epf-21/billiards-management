import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/auth/repositories/auth_repository.dart';

class ActualizarUsuario {
  const ActualizarUsuario(this._repository);

  final AuthRepository _repository;

  Future<void> call({
    required Usuario actor,
    required int id,
    required String nombre,
    required String usuario,
    required RolUsuario rol,
    required bool activo,
  }) async {
    if (!actor.esAdministrador) {
      throw const AppError(
        code: 'forbidden',
        message: 'Solo un administrador puede editar usuarios.',
      );
    }

    final target = await _repository.findById(id);
    if (target == null) {
      throw const NotFoundError('Usuario no encontrado.');
    }

    final normalized = usuario.trim().toLowerCase();
    if (nombre.trim().isEmpty || normalized.isEmpty) {
      throw const ValidationError('Completa nombre y usuario.');
    }
    if (await _repository.usernameExists(normalized, excludingId: id)) {
      throw const ConflictError('El usuario ya existe.');
    }

    final removesAdmin =
        target.esAdministrador && (!activo || rol != RolUsuario.administrador);
    if (removesAdmin && await _repository.countActiveAdmins() <= 1) {
      throw const ConflictError(
        'No puedes desactivar o degradar al último administrador.',
      );
    }

    await _repository.update(
      CambiosUsuario(
        id: id,
        nombre: nombre.trim(),
        usuario: normalized,
        rol: rol,
        activo: activo,
      ),
    );
  }
}
