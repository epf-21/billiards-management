import 'package:drift/drift.dart';
import 'package:pos/domain/history/entities/history_filter.dart';
import 'package:pos/domain/history/entities/history_result.dart';
import 'package:pos/domain/history/entities/history_sale.dart';
import 'package:pos/domain/history/entities/history_session.dart';
import 'package:pos/domain/history/repositories/history_repository.dart';
import 'package:pos/domain/sales/entities/estado_venta.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/infrastructure/database/app_database.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  const HistoryRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<HistoryResult> load(HistoryFilter filter) async {
    final from = filter.fromUtc.millisecondsSinceEpoch ~/ 1000;
    final to = filter.toUtc.millisecondsSinceEpoch ~/ 1000;
    final search = '%${filter.query.trim().toLowerCase()}%';
    return HistoryResult(
      sales: await _sales(filter.userId, from, to, search),
      sessions: await _sessions(filter.userId, from, to, search),
    );
  }

  Future<List<HistorySale>> _sales(
    int? userId,
    int from,
    int to,
    String search,
  ) async {
    final userClause = userId == null ? '' : 'AND v.creado_por_usuario_id = ?';
    final variables = <Variable<Object>>[
      Variable.withInt(from),
      Variable.withInt(to),
      if (userId != null) Variable.withInt(userId),
      Variable.withString(search),
      Variable.withString(search),
      Variable.withString(search),
    ];
    final rows = await _database.customSelect('''
SELECT v.id AS id,
       v.monto_total AS monto_total,
       v.estado AS estado,
       v.creado_en AS creado_en,
       u.nombre AS cajero,
       COALESCE((
         SELECT GROUP_CONCAT(d.nombre_producto || ' x' || d.cantidad, ', ')
         FROM detalle_ventas d
         WHERE d.venta_id = v.id
       ), 'Sin productos') AS detalle
FROM ventas v
JOIN usuarios u ON u.id = v.creado_por_usuario_id
WHERE v.creado_en >= ? AND v.creado_en <= ?
$userClause
AND (
  lower(u.nombre) LIKE ?
  OR CAST(v.id AS TEXT) LIKE ?
  OR EXISTS (
    SELECT 1 FROM detalle_ventas d
    WHERE d.venta_id = v.id AND lower(d.nombre_producto) LIKE ?
  )
)
ORDER BY v.creado_en DESC, v.id DESC
''', variables: variables).get();
    return rows
        .map(
          (row) => HistorySale(
            id: row.read<int>('id'),
            total: row.read<int>('monto_total'),
            estado: EstadoVenta.fromDb(row.read<String>('estado')),
            cajero: row.read<String>('cajero'),
            detalle: row.read<String>('detalle'),
            creadoEn: _date(row.read<int>('creado_en')),
          ),
        )
        .toList(growable: false);
  }

  Future<List<HistorySession>> _sessions(
    int? userId,
    int from,
    int to,
    String search,
  ) async {
    final userClause = userId == null ? '' : 'AND s.abierta_por_usuario_id = ?';
    final variables = <Variable<Object>>[
      Variable.withInt(from),
      Variable.withInt(to),
      if (userId != null) Variable.withInt(userId),
      Variable.withString(search),
      Variable.withString(search),
      Variable.withString(search),
    ];
    final rows = await _database.customSelect('''
SELECT s.id AS id,
       m.nombre AS mesa,
       u.nombre AS cajero,
       s.estado AS estado,
       s.iniciada_en AS iniciada_en,
       s.finalizada_en AS finalizada_en,
       s.precio_hora AS precio_hora,
       c.monto_total AS monto_cuenta,
       c.estado AS estado_cuenta
FROM sesiones_juego s
JOIN mesas m ON m.id = s.mesa_id
JOIN usuarios u ON u.id = s.abierta_por_usuario_id
LEFT JOIN cuentas c ON c.sesion_juego_id = s.id
WHERE s.iniciada_en >= ? AND s.iniciada_en <= ?
$userClause
AND (
  lower(m.nombre) LIKE ?
  OR lower(u.nombre) LIKE ?
  OR CAST(s.id AS TEXT) LIKE ?
)
ORDER BY s.iniciada_en DESC, s.id DESC
''', variables: variables).get();
    return rows
        .map(
          (row) => HistorySession(
            id: row.read<int>('id'),
            mesa: row.read<String>('mesa'),
            cajero: row.read<String>('cajero'),
            estado: EstadoSesion.fromDb(row.read<String>('estado')),
            iniciadaEn: _date(row.read<int>('iniciada_en')),
            finalizadaEn: _dateOrNull(row.read<int?>('finalizada_en')),
            precioHora: row.read<int>('precio_hora'),
            montoCuenta: row.read<int?>('monto_cuenta'),
            estadoCuenta: row.read<String?>('estado_cuenta'),
          ),
        )
        .toList(growable: false);
  }

  DateTime _date(int seconds) {
    return DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true);
  }

  DateTime? _dateOrNull(int? seconds) {
    return seconds == null ? null : _date(seconds);
  }
}
