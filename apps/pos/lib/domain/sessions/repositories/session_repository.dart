import 'package:pos/domain/cash/entities/cuenta.dart';
import 'package:pos/domain/cash/entities/descuento_cuenta.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';

class StartSessionData {
  const StartSessionData({
    required this.tableId,
    required this.userId,
    required this.mode,
    required this.contractedMinutes,
    required this.at,
  });

  final int tableId;
  final int userId;
  final ModalidadSesion mode;
  final int? contractedMinutes;
  final DateTime at;
}

class FinishSessionData {
  const FinishSessionData({
    required this.sessionId,
    required this.userId,
    required this.at,
    this.discount,
  });

  final int sessionId;
  final int userId;
  final DateTime at;
  final DescuentoCuenta? discount;
}

abstract interface class SessionRepository {
  Future<List<SesionDetalle>> listOpen();
  Future<SesionDetalle?> detail(int sessionId);
  Future<SesionJuego> start(StartSessionData data);
  Future<void> pause(int sessionId, DateTime at);
  Future<void> resume(int sessionId, DateTime at, {bool convertToFree = false});
  Future<SesionJuego> changeTable({
    required int sessionId,
    required int targetTableId,
    required DateTime at,
  });
  Future<Cuenta> finish(FinishSessionData data);
}
