import 'package:drift/drift.dart';
import 'package:pos/infrastructure/database/tables/access_tables.dart';
import 'package:pos/infrastructure/database/tables/session_tables.dart';

class CashShifts extends Table {
  @override
  String get tableName => 'turnos_caja';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get abiertoPorUsuarioId =>
      integer().named('abierto_por_usuario_id').references(Users, #id)();
  TextColumn get responsableNombre =>
      text().named('responsable_nombre').nullable()();
  TextColumn get estado => text().withDefault(const Constant('abierto'))();
  IntColumn get montoApertura =>
      integer().named('monto_apertura').withDefault(const Constant(0))();
  IntColumn get montoCierre => integer().named('monto_cierre').nullable()();
  DateTimeColumn get abiertoEn => dateTime()
      .named('abierto_en')
      .clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get cerradoEn => dateTime().named('cerrado_en').nullable()();
}

class Accounts extends Table {
  @override
  String get tableName => 'cuentas';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get sesionJuegoId =>
      integer().named('sesion_juego_id').references(GameSessions, #id)();
  IntColumn get turnoCajaId =>
      integer().named('turno_caja_id').nullable().references(CashShifts, #id)();
  IntColumn get montoTiempo => integer().named('monto_tiempo')();
  IntColumn get montoDescuento =>
      integer().named('monto_descuento').withDefault(const Constant(0))();
  IntColumn get montoTotal => integer().named('monto_total')();
  TextColumn get estado => text().withDefault(const Constant('pendiente'))();
  IntColumn get anuladaPorUsuarioId => integer()
      .named('anulada_por_usuario_id')
      .nullable()
      .references(Users, #id)();
  TextColumn get motivoAnulacion =>
      text().named('motivo_anulacion').nullable()();
  DateTimeColumn get anuladaEn => dateTime().named('anulada_en').nullable()();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}

class AccountDiscounts extends Table {
  @override
  String get tableName => 'descuentos_cuenta';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get cuentaId =>
      integer().named('cuenta_id').references(Accounts, #id)();
  TextColumn get tipo => text()();
  IntColumn get monto => integer()();
  IntColumn get horasDescontadas =>
      integer().named('horas_descontadas').nullable()();
  IntColumn get precioHora => integer().named('precio_hora').nullable()();
  TextColumn get motivo => text().nullable()();
  IntColumn get creadoPorUsuarioId =>
      integer().named('creado_por_usuario_id').references(Users, #id)();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}
