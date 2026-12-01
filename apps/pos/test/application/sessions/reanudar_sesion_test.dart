import 'package:flutter_test/flutter_test.dart';
import 'package:pos/application/sessions/usecases/reanudar_sesion.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/repositories/session_repository.dart';
import 'package:pos/infrastructure/database/app_database.dart';
import 'package:pos/infrastructure/sessions/repositories/session_repository_impl.dart';

void main() {
  late AppDatabase database;
  late SessionRepositoryImpl sessions;
  late int userId;
  late int tableId;
  final start = DateTime.utc(2026, 1, 1, 20);

  setUp(() async {
    database = AppDatabase.inMemory();
    sessions = SessionRepositoryImpl(database);
    userId = await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            nombre: 'Cajero',
            usuario: 'cajero',
            hashAcceso: 'hash',
          ),
        );
    final rateId = await database
        .into(database.rates)
        .insert(RatesCompanion.insert(nombre: 'Estándar', precioHora: 1500));
    tableId = await database
        .into(database.billiardTables)
        .insert(
          BilliardTablesCompanion.insert(tarifaId: rateId, nombre: 'Mesa 1'),
        );
  });

  tearDown(() => database.close());

  test(
    'resuming after a fixed limit converts the session to free time',
    () async {
      final session = await sessions.start(
        StartSessionData(
          tableId: tableId,
          userId: userId,
          mode: ModalidadSesion.tiempoDefinido,
          contractedMinutes: 30,
          at: start,
        ),
      );
      await sessions.pause(session.id, start.add(const Duration(minutes: 30)));

      await ReanudarSesion(
        sessions,
        () => start.add(const Duration(minutes: 30)),
      )(session.id);

      final detail = await sessions.detail(session.id);
      expect(detail!.sesion.modalidad, ModalidadSesion.libre);
      expect(detail.sesion.minutosContratados, isNull);
    },
  );

  test('resuming before the fixed limit keeps the fixed mode', () async {
    final session = await sessions.start(
      StartSessionData(
        tableId: tableId,
        userId: userId,
        mode: ModalidadSesion.tiempoDefinido,
        contractedMinutes: 30,
        at: start,
      ),
    );
    await sessions.pause(session.id, start.add(const Duration(minutes: 10)));

    await ReanudarSesion(
      sessions,
      () => start.add(const Duration(minutes: 10)),
    )(session.id);

    final detail = await sessions.detail(session.id);
    expect(detail!.sesion.modalidad, ModalidadSesion.tiempoDefinido);
    expect(detail.sesion.minutosContratados, 30);
  });
}
