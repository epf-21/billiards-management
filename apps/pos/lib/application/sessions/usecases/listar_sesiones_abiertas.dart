import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';

class ListarSesionesAbiertas {
  const ListarSesionesAbiertas(this._repository);

  final SessionRepository _repository;

  Future<List<SesionDetalle>> call() => _repository.listOpen();
}
