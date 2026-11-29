import 'package:drift/drift.dart';
import 'package:pos/infrastructure/database/tables/access_tables.dart';
import 'package:pos/infrastructure/database/tables/catalog_tables.dart';

class GameSessions extends Table {
  @override
  String get tableName => 'sesiones_juego';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get mesaId =>
      integer().named('mesa_id').references(BilliardTables, #id)();
  IntColumn get tarifaId =>
      integer().named('tarifa_id').references(Rates, #id)();
  IntColumn get precioHora => integer().named('precio_hora')();
  IntColumn get abiertaPorUsuarioId =>
      integer().named('abierta_por_usuario_id').references(Users, #id)();
  TextColumn get modalidad => text().withDefault(const Constant('libre'))();
  IntColumn get minutosContratados =>
      integer().named('minutos_contratados').nullable()();
  TextColumn get estado => text().withDefault(const Constant('activa'))();
  DateTimeColumn get iniciadaEn => dateTime().named('iniciada_en')();
  DateTimeColumn get finalizadaEn =>
      dateTime().named('finalizada_en').nullable()();
  TextColumn get notas => text().nullable()();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get actualizadoEn => dateTime()
      .named('actualizado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}

class SessionPauses extends Table {
  @override
  String get tableName => 'pausas_sesion';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get sesionJuegoId =>
      integer().named('sesion_juego_id').references(GameSessions, #id)();
  DateTimeColumn get pausadaEn => dateTime().named('pausada_en')();
  DateTimeColumn get reanudadaEn =>
      dateTime().named('reanudada_en').nullable()();
}

class TableChanges extends Table {
  @override
  String get tableName => 'cambios_mesa';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get sesionJuegoId =>
      integer().named('sesion_juego_id').references(GameSessions, #id)();
  @ReferenceName('sourceTableChanges')
  IntColumn get mesaOrigenId =>
      integer().named('mesa_origen_id').references(BilliardTables, #id)();
  @ReferenceName('targetTableChanges')
  IntColumn get mesaDestinoId =>
      integer().named('mesa_destino_id').references(BilliardTables, #id)();
  DateTimeColumn get cambiadaEn => dateTime().named('cambiada_en')();
  IntColumn get minutosJugados => integer().named('minutos_jugados')();
  IntColumn get precioHora => integer().named('precio_hora')();
  IntColumn get monto => integer()();
}
