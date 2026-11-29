import 'package:drift/drift.dart';

class Users extends Table {
  @override
  String get tableName => 'usuarios';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get usuario => text()();
  TextColumn get hashAcceso => text().named('hash_acceso')();
  TextColumn get rol => text().withDefault(const Constant('cajero'))();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get creadoEn => dateTime()
      .named('creado_en')
      .clientDefault(() => DateTime.now().toUtc())();
  DateTimeColumn get actualizadoEn => dateTime()
      .named('actualizado_en')
      .clientDefault(() => DateTime.now().toUtc())();
}
