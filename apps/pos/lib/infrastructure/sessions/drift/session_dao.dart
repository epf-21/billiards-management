import 'package:drift/drift.dart';
import 'package:pos/domain/sessions/entities/cambio_mesa.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/pausa_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class SessionDao {
  const SessionDao(this._database);

  final AppDatabase _database;

  Future<List<GameSession>> listOpenRows() {
    final query = _database.select(_database.gameSessions)
      ..where(
        (table) => table.estado.isIn(['activa', 'en_pausa']),
      )
      ..orderBy([(table) => OrderingTerm.asc(table.iniciadaEn)]);
    return query.get();
  }

  Future<GameSession?> rowById(int id) {
    final query = _database.select(_database.gameSessions)
      ..where((table) => table.id.equals(id));
    return query.getSingleOrNull();
  }

  Future<List<SessionPause>> pausesFor(int sessionId) {
    final query = _database.select(_database.sessionPauses)
      ..where((table) => table.sesionJuegoId.equals(sessionId))
      ..orderBy([(table) => OrderingTerm.asc(table.pausadaEn)]);
    return query.get();
  }

  Future<List<TableChange>> changesFor(int sessionId) {
    final query = _database.select(_database.tableChanges)
      ..where((table) => table.sesionJuegoId.equals(sessionId))
      ..orderBy([(table) => OrderingTerm.asc(table.cambiadaEn)]);
    return query.get();
  }

  Future<SesionDetalle?> detail(int sessionId) async {
    final row = await rowById(sessionId);
    if (row == null) return null;
    final pauses = await pausesFor(sessionId);
    final changes = await changesFor(sessionId);
    return SesionDetalle(
      sesion: toDomain(row),
      pausas: pauses.map(toPauseDomain).toList(growable: false),
      cambios: changes.map(toChangeDomain).toList(growable: false),
    );
  }

  SesionJuego toDomain(GameSession row) {
    return SesionJuego(
      id: row.id,
      mesaId: row.mesaId,
      tarifaId: row.tarifaId,
      precioHora: row.precioHora,
      abiertaPorUsuarioId: row.abiertaPorUsuarioId,
      modalidad: ModalidadSesion.fromDb(row.modalidad),
      minutosContratados: row.minutosContratados,
      estado: EstadoSesion.fromDb(row.estado),
      iniciadaEn: row.iniciadaEn.toUtc(),
      finalizadaEn: row.finalizadaEn?.toUtc(),
      notas: row.notas,
      creadoEn: row.creadoEn.toUtc(),
      actualizadoEn: row.actualizadoEn.toUtc(),
    );
  }

  PausaSesion toPauseDomain(SessionPause row) {
    return PausaSesion(
      id: row.id,
      sesionJuegoId: row.sesionJuegoId,
      pausadaEn: row.pausadaEn.toUtc(),
      reanudadaEn: row.reanudadaEn?.toUtc(),
    );
  }

  CambioMesa toChangeDomain(TableChange row) {
    return CambioMesa(
      id: row.id,
      sesionJuegoId: row.sesionJuegoId,
      mesaOrigenId: row.mesaOrigenId,
      mesaDestinoId: row.mesaDestinoId,
      cambiadaEn: row.cambiadaEn.toUtc(),
      minutosJugados: row.minutosJugados,
      precioHora: row.precioHora,
      monto: row.monto,
    );
  }
}
