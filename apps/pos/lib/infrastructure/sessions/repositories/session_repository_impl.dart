import 'package:drift/drift.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/domain/cash/entities/cuenta.dart';
import 'package:pos/domain/sessions/entities/cambio_mesa.dart';
import 'package:pos/domain/sessions/entities/pausa_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/sessions/drift/session_dao.dart';

class SessionRepositoryImpl implements SessionRepository {
  SessionRepositoryImpl(this._database) : _dao = SessionDao(_database);

  final AppDatabase _database;
  final SessionDao _dao;

  @override
  Future<List<SesionDetalle>> listOpen() async {
    final rows = await _dao.listOpenRows();
    final details = <SesionDetalle>[];
    for (final row in rows) {
      final detail = await _dao.detail(row.id);
      if (detail != null) details.add(detail);
    }
    return details;
  }

  @override
  Future<SesionDetalle?> detail(int sessionId) => _dao.detail(sessionId);

  @override
  Future<SesionJuego> start(StartSessionData data) {
    return _database.transaction(() async {
      final table = await _table(data.tableId);
      if (!table.activa || table.estado == 'mantenimiento') {
        throw const ConflictError('La mesa no está disponible.');
      }
      final open = await _openSessionForTable(data.tableId);
      if (open != null) {
        throw const ConflictError('La mesa ya tiene una sesión abierta.');
      }
      final rate = await _rate(table.tarifaId);
      if (!rate.activa) {
        throw const ConflictError('La tarifa de la mesa no está activa.');
      }

      final id = await _database
          .into(_database.gameSessions)
          .insert(
            GameSessionsCompanion.insert(
              mesaId: data.tableId,
              tarifaId: rate.id,
              precioHora: rate.precioHora,
              abiertaPorUsuarioId: data.userId,
              modalidad: Value(data.mode.dbValue),
              minutosContratados: Value(data.contractedMinutes),
              iniciadaEn: data.at,
            ),
          );
      await _setTableStatus(data.tableId, 'ocupada', data.at);
      final row = await _sessionRow(id);
      return _dao.toDomain(row);
    });
  }

  @override
  Future<void> pause(int sessionId, DateTime at) {
    return _database.transaction(() async {
      final row = await _sessionRowOrThrow(sessionId);
      if (row.estado != 'activa') {
        throw const ConflictError('La sesión no está activa.');
      }
      await (_database.update(
        _database.gameSessions,
      )..where((table) => table.id.equals(sessionId))).write(
        GameSessionsCompanion(
          estado: const Value('en_pausa'),
          actualizadoEn: Value(at),
        ),
      );
      await _database
          .into(_database.sessionPauses)
          .insert(
            SessionPausesCompanion.insert(
              sesionJuegoId: sessionId,
              pausadaEn: at,
            ),
          );
    });
  }

  @override
  Future<void> resume(
    int sessionId,
    DateTime at, {
    bool convertToFree = false,
  }) {
    return _database.transaction(() async {
      final row = await _sessionRowOrThrow(sessionId);
      if (row.estado != 'en_pausa') {
        throw const ConflictError('La sesión no está en pausa.');
      }
      final pauseQuery = _database.select(_database.sessionPauses)
        ..where(
          (table) =>
              table.sesionJuegoId.equals(sessionId) &
              table.reanudadaEn.isNull(),
        )
        ..orderBy([(table) => OrderingTerm.desc(table.pausadaEn)])
        ..limit(1);
      final pause = await pauseQuery.getSingleOrNull();
      if (pause == null) {
        throw const ConflictError('No hay una pausa abierta.');
      }
      await (_database.update(_database.sessionPauses)
            ..where((table) => table.id.equals(pause.id)))
          .write(SessionPausesCompanion(reanudadaEn: Value(at)));
      await (_database.update(
        _database.gameSessions,
      )..where((table) => table.id.equals(sessionId))).write(
        GameSessionsCompanion(
          estado: const Value('activa'),
          modalidad: convertToFree
              ? const Value('libre')
              : const Value.absent(),
          minutosContratados: convertToFree
              ? const Value<int?>(null)
              : const Value.absent(),
          actualizadoEn: Value(at),
        ),
      );
    });
  }

  @override
  Future<SesionJuego> changeTable({
    required int sessionId,
    required int targetTableId,
    required DateTime at,
  }) {
    return _database.transaction(() async {
      final row = await _sessionRowOrThrow(sessionId);
      if (row.estado != 'activa') {
        throw const ConflictError('La sesión no está activa.');
      }
      if (row.mesaId == targetTableId) {
        throw const ValidationError('Selecciona una mesa distinta.');
      }

      final target = await _table(targetTableId);
      if (!target.activa || target.estado == 'mantenimiento') {
        throw const ConflictError('La mesa destino no está disponible.');
      }
      if (await _openSessionForTable(targetTableId) != null) {
        throw const ConflictError('La mesa destino ya está ocupada.');
      }
      final targetRate = await _rate(target.tarifaId);
      if (!targetRate.activa) {
        throw const ConflictError('La tarifa destino no está activa.');
      }

      final pauses = await _pauses(sessionId);
      final changes = await _changes(sessionId);
      final segmentStart = changes.isEmpty
          ? row.iniciadaEn
          : changes.last.cambiadaEn;
      final minutes = Pricing.playedMinutes(
        start: segmentStart,
        end: at,
        pauses: pauses,
      );
      final amount = Pricing.amountCents(
        rateCents: row.precioHora,
        minutes: minutes,
      );

      await _database
          .into(_database.tableChanges)
          .insert(
            TableChangesCompanion.insert(
              sesionJuegoId: sessionId,
              mesaOrigenId: row.mesaId,
              mesaDestinoId: targetTableId,
              cambiadaEn: at,
              minutosJugados: minutes,
              precioHora: row.precioHora,
              monto: amount,
            ),
          );
      await (_database.update(
        _database.gameSessions,
      )..where((table) => table.id.equals(sessionId))).write(
        GameSessionsCompanion(
          mesaId: Value(targetTableId),
          tarifaId: Value(targetRate.id),
          precioHora: Value(targetRate.precioHora),
          actualizadoEn: Value(at),
        ),
      );
      await _setTableStatus(row.mesaId, 'libre', at);
      await _setTableStatus(targetTableId, 'ocupada', at);

      final updated = await _sessionRow(sessionId);
      return _dao.toDomain(updated);
    });
  }

  @override
  Future<Cuenta> finish(FinishSessionData data) {
    return _database.transaction(() async {
      final row = await _sessionRowOrThrow(data.sessionId);
      if (row.estado == 'finalizada') {
        throw const ConflictError('La sesión ya está finalizada.');
      }

      final pauses = await _pauses(data.sessionId);
      final changes = await _changes(data.sessionId);
      final detail = SesionDetalle(
        sesion: _dao.toDomain(row),
        pausas: pauses,
        cambios: changes,
      );
      final quote = Pricing.quote(detail, data.at);
      final discount = data.discount;
      final discountAmount = discount?.monto ?? 0;
      if (discountAmount > quote.timeCents) {
        throw const ValidationError(
          'El descuento supera el tiempo de la cuenta.',
        );
      }
      final total = quote.timeCents - discountAmount;

      await (_database.update(
        _database.gameSessions,
      )..where((table) => table.id.equals(data.sessionId))).write(
        GameSessionsCompanion(
          estado: const Value('finalizada'),
          finalizadaEn: Value(data.at),
          actualizadoEn: Value(data.at),
        ),
      );
      await _setTableStatus(row.mesaId, 'libre', data.at);

      final accountId = await _database
          .into(_database.accounts)
          .insert(
            AccountsCompanion.insert(
              sesionJuegoId: data.sessionId,
              montoTiempo: quote.timeCents,
              montoDescuento: Value(discountAmount),
              montoTotal: total,
              estado: const Value('pendiente'),
              creadoEn: Value(data.at),
            ),
          );

      if (discount != null && discountAmount > 0) {
        await _database
            .into(_database.accountDiscounts)
            .insert(
              AccountDiscountsCompanion.insert(
                cuentaId: accountId,
                tipo: discount.tipo.dbValue,
                monto: discount.monto,
                horasDescontadas: Value(discount.horasDescontadas),
                precioHora: Value(discount.precioHora),
                motivo: const Value('Cierre de cuenta'),
                creadoPorUsuarioId: data.userId,
                creadoEn: Value(data.at),
              ),
            );
      }

      return Cuenta(
        id: accountId,
        sesionJuegoId: data.sessionId,
        montoTiempo: quote.timeCents,
        montoDescuento: discountAmount,
        montoTotal: total,
        estado: 'pendiente',
        creadoEn: data.at,
      );
    });
  }

  Future<BilliardTable> _table(int id) async {
    final query = _database.select(_database.billiardTables)
      ..where((table) => table.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) throw const NotFoundError('Mesa no encontrada.');
    return row;
  }

  Future<Rate> _rate(int id) async {
    final query = _database.select(_database.rates)
      ..where((table) => table.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) throw const NotFoundError('Tarifa no encontrada.');
    return row;
  }

  Future<GameSession?> _openSessionForTable(int tableId) async {
    final query = _database.select(_database.gameSessions)
      ..where(
        (table) =>
            table.mesaId.equals(tableId) &
            table.estado.isIn(['activa', 'en_pausa']),
      )
      ..limit(1);
    return query.getSingleOrNull();
  }

  Future<GameSession> _sessionRow(int id) async {
    final query = _database.select(_database.gameSessions)
      ..where((table) => table.id.equals(id));
    return query.getSingle();
  }

  Future<GameSession> _sessionRowOrThrow(int id) async {
    final query = _database.select(_database.gameSessions)
      ..where((table) => table.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) throw const NotFoundError('Sesión no encontrada.');
    return row;
  }

  Future<void> _setTableStatus(int tableId, String status, DateTime at) async {
    await (_database.update(
      _database.billiardTables,
    )..where((table) => table.id.equals(tableId))).write(
      BilliardTablesCompanion(estado: Value(status), actualizadoEn: Value(at)),
    );
  }

  Future<List<PausaSesion>> _pauses(int sessionId) async {
    final query = _database.select(_database.sessionPauses)
      ..where((table) => table.sesionJuegoId.equals(sessionId))
      ..orderBy([(table) => OrderingTerm.asc(table.pausadaEn)]);
    final rows = await query.get();
    return rows.map(_dao.toPauseDomain).toList(growable: false);
  }

  Future<List<CambioMesa>> _changes(int sessionId) async {
    final query = _database.select(_database.tableChanges)
      ..where((table) => table.sesionJuegoId.equals(sessionId))
      ..orderBy([(table) => OrderingTerm.asc(table.cambiadaEn)]);
    final rows = await query.get();
    return rows.map(_dao.toChangeDomain).toList(growable: false);
  }
}
