import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/cash/widgets/payment_dialog.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/salon/models/salon_table_view_data.dart';
import 'package:pos/presentation/salon/widgets/salon_table_card.dart';
import 'package:pos/presentation/sessions/providers/session_providers.dart';
import 'package:pos/presentation/sessions/widgets/change_table_dialog.dart';
import 'package:pos/presentation/sessions/widgets/finalize_session_dialog.dart';
import 'package:pos/presentation/sessions/widgets/live_session_panel.dart';
import 'package:pos/presentation/sessions/widgets/start_session_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_filter_chip.dart';

class SalonPage extends ConsumerStatefulWidget {
  const SalonPage({super.key});

  @override
  ConsumerState<SalonPage> createState() => _SalonPageState();
}

class _SalonPageState extends ConsumerState<SalonPage> {
  int? _selectedId;
  EstadoMesa? _filter;
  String _query = '';
  DateTime _now = DateTime.now().toUtc();
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now().toUtc());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 700;
    final pagePadding = narrow ? AppSpacing.lg : AppSpacing.xl;
    final tablesAsync = ref.watch(tablesProvider);
    final sessionsAsync = ref.watch(openSessionsProvider);
    final rates = ref.watch(ratesProvider).valueOrNull ?? const <Tarifa>[];
    final user = ref.watch(authControllerProvider);
    if (user == null) return const SizedBox.shrink();

    return tablesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudieron cargar las mesas',
        message: error.toString(),
        icon: Icons.table_restaurant_outlined,
      ),
      data: (tables) {
        if (sessionsAsync.isLoading && !sessionsAsync.hasValue) {
          return const Center(child: CircularProgressIndicator());
        }
        final sessions = sessionsAsync.valueOrNull ?? const <SesionDetalle>[];
        final ratesById = {for (final rate in rates) rate.id: rate};
        final sessionsByTable = {
          for (final detail in sessions) detail.sesion.mesaId: detail,
        };
        final selectedId =
            _selectedId ??
            (tables
                    .where((table) => sessionsByTable.containsKey(table.id))
                    .firstOrNull
                    ?.id ??
                (tables.isEmpty ? null : tables.first.id));
        final selectedTable = tables
            .where((table) => table.id == selectedId)
            .firstOrNull;
        final selectedDetail = selectedTable == null
            ? null
            : sessionsByTable[selectedTable.id];
        final selectedRate = selectedTable == null
            ? null
            : ratesById[selectedTable.tarifaId];
        final selectedQuote = selectedDetail == null
            ? null
            : Pricing.quote(selectedDetail, _now);

        final visible = tables
            .where((table) {
              final statusMatch = _filter == null || table.estado == _filter;
              final queryMatch =
                  _query.isEmpty || table.nombre.toLowerCase().contains(_query);
              return statusMatch && queryMatch;
            })
            .toList(growable: false);

        final content = Padding(
          padding: EdgeInsets.all(pagePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(
                tables: tables,
                onSearch: (value) =>
                    setState(() => _query = value.trim().toLowerCase()),
                filter: _filter,
                onFilter: (value) => setState(() => _filter = value),
                onRefresh: _refresh,
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: tables.isEmpty
                    ? const AppEmptyState(
                        title: 'Sin mesas',
                        message: 'Crea una tarifa y una mesa en Productos.',
                        icon: Icons.table_restaurant_outlined,
                      )
                    : SingleChildScrollView(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final columns = constraints.maxWidth > 720
                                ? 4
                                : constraints.maxWidth > 520
                                ? 3
                                : 2;
                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: visible.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    mainAxisExtent: 158,
                                    crossAxisSpacing: AppSpacing.md,
                                    mainAxisSpacing: AppSpacing.md,
                                  ),
                              itemBuilder: (context, index) {
                                final table = visible[index];
                                final rate = ratesById[table.tarifaId];
                                final detail = sessionsByTable[table.id];
                                final view = _toView(table, rate, detail, _now);
                                return SalonTableCard(
                                  table: view,
                                  selected: table.id == selectedId,
                                  onTap: () =>
                                      setState(() => _selectedId = table.id),
                                );
                              },
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        );

        final Widget panel = selectedTable == null
            ? const AppEmptyState(
                title: 'Sin mesas',
                message: 'Crea una mesa para comenzar.',
                icon: Icons.table_restaurant_outlined,
              )
            : LiveSessionPanel(
                table: selectedTable,
                rate: selectedRate,
                detail: selectedDetail,
                quote: selectedQuote,
                onStart: () =>
                    _startSession(selectedTable, selectedRate, user.id),
                onPause: () => _pause(selectedDetail?.sesion.id),
                onResume: () => _resume(selectedDetail?.sesion.id),
                onChangeTable: () =>
                    _changeTable(selectedTable, tables, ratesById),
                onFinish: () {
                  if (selectedDetail != null && selectedQuote != null) {
                    _finishSession(selectedDetail, selectedQuote, user.id);
                  }
                },
              );

        return LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 1120;
            if (!wide) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: narrow ? 760 : 650, child: content),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        pagePadding,
                        0,
                        pagePadding,
                        pagePadding,
                      ),
                      child: panel,
                    ),
                  ],
                ),
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: content),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    0,
                    AppSpacing.huge,
                    AppSpacing.xl,
                    AppSpacing.xl,
                  ),
                  child: SizedBox(width: 404, child: panel),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _startSession(Mesa? table, Tarifa? rate, int userId) async {
    if (table == null) return;
    final choice = await StartSessionDialog.show(
      context,
      table: table,
      rate: rate,
    );
    if (choice == null || !mounted) return;
    try {
      await ref.read(iniciarSesionProvider)(
        tableId: table.id,
        userId: userId,
        mode: choice.mode,
        contractedMinutes: choice.minutes,
      );
      setState(() => _selectedId = table.id);
      _refresh();
      _snack('${table.nombre} abierta.');
    } catch (error) {
      if (error is NotFoundError) {
        _sessionLost();
      } else {
        _snack(_message(error), error: true);
      }
    }
  }

  Future<void> _pause(int? sessionId) async {
    if (sessionId == null) return;
    try {
      await ref.read(pausarSesionProvider)(sessionId);
      _refresh();
    } catch (error) {
      if (error is NotFoundError) {
        _sessionLost();
      } else {
        _snack(_message(error), error: true);
      }
    }
  }

  Future<void> _resume(int? sessionId) async {
    if (sessionId == null) return;
    try {
      await ref.read(reanudarSesionProvider)(sessionId);
      _refresh();
    } catch (error) {
      if (error is NotFoundError) {
        _sessionLost();
      } else {
        _snack(_message(error), error: true);
      }
    }
  }

  Future<void> _changeTable(
    Mesa table,
    List<Mesa> tables,
    Map<int, Tarifa> rates,
  ) async {
    final targetId = await ChangeTableDialog.show(
      context,
      current: table,
      tables: tables,
      rates: {for (final entry in rates.entries) entry.key: entry.value},
    );
    if (targetId == null || !mounted) return;
    try {
      await ref.read(cambiarMesaProvider)(
        sessionId: _sessionForTable(table.id)!,
        targetTableId: targetId,
      );
      setState(() => _selectedId = targetId);
      _refresh();
    } catch (error) {
      if (error is NotFoundError) {
        _sessionLost();
      } else {
        _snack(_message(error), error: true);
      }
    }
  }

  Future<void> _finishSession(
    SesionDetalle detail,
    SessionQuote quote,
    int userId,
  ) async {
    final account = await FinalizeSessionDialog.show(
      context,
      detail: detail,
      quote: quote,
      userId: userId,
      onSessionLost: _sessionLost,
    );
    if (account == null || !mounted) return;
    setState(() => _selectedId = detail.sesion.mesaId);
    _refresh();
    final tableName =
        ref
            .read(tablesProvider)
            .valueOrNull
            ?.where((table) => table.id == detail.sesion.mesaId)
            .firstOrNull
            ?.nombre ??
        'Mesa #${detail.sesion.mesaId}';
    final payment = await PaymentDialog.show(
      context,
      cuentaId: account.id,
      ventaId: null,
      totalCents: account.montoTotal,
      paidCents: 0,
      subjectLabel: 'Cuenta · $tableName',
    );
    if (!mounted) return;
    if (payment != null) {
      _refreshCash();
      _snack('Cuenta cobrada. La mesa quedó libre.');
    } else {
      _snack('Cuenta generada. Queda pendiente en Caja.');
    }
  }

  void _sessionLost() {
    if (!mounted) return;
    _refresh();
    _snack('La sesión ya no existe. Se actualizó el salón.', error: true);
  }

  void _refreshCash() {
    ref.invalidate(pendingAccountsProvider);
    ref.invalidate(cashSummaryProvider);
    ref.invalidate(cashPaymentsProvider);
    ref.invalidate(cashMovementsProvider);
  }

  int? _sessionForTable(int tableId) {
    return ref
        .read(openSessionsProvider)
        .valueOrNull
        ?.where((detail) => detail.sesion.mesaId == tableId)
        .firstOrNull
        ?.sesion
        .id;
  }

  void _refresh() {
    ref.invalidate(tablesProvider);
    ref.invalidate(openSessionsProvider);
  }

  void _snack(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? AppColors.red : AppColors.felt900,
      ),
    );
  }

  String _message(Object error) {
    return error is AppError ? error.message : 'Ocurrió un error.';
  }

  SalonTableViewData _toView(
    Mesa table,
    Tarifa? rate,
    SesionDetalle? detail,
    DateTime now,
  ) {
    final rateCents = detail?.sesion.precioHora ?? rate?.precioHora ?? 0;
    final rateName = rate?.nombre ?? 'Sin tarifa';
    if (detail != null) {
      final quote = Pricing.quote(detail, now);
      return SalonTableViewData(
        id: table.id,
        name: table.nombre,
        status: SalonTableStatus.busy,
        rate: rateCents,
        rateName: rateName,
        primary: _formatMinutes(quote.minutes),
        secondary: rateName,
        total: Money(quote.timeCents).formatted,
        duration: _formatDuration(quote.seconds),
      );
    }
    return switch (table.estado) {
      EstadoMesa.libre => SalonTableViewData(
        id: table.id,
        name: table.nombre,
        status: SalonTableStatus.free,
        rate: rateCents,
        rateName: rateName,
        primary: 'LIBRE',
        secondary: rateName,
        total: '${Money(rateCents).formatted}/h',
      ),
      EstadoMesa.reservada => SalonTableViewData(
        id: table.id,
        name: table.nombre,
        status: SalonTableStatus.reserved,
        rate: rateCents,
        rateName: rateName,
        primary: 'Reservada',
        secondary: rateName,
        total: 'Reserva',
      ),
      EstadoMesa.mantenimiento => SalonTableViewData(
        id: table.id,
        name: table.nombre,
        status: SalonTableStatus.maintenance,
        rate: rateCents,
        rateName: rateName,
        primary: 'Fuera de servicio',
        secondary: 'No disponible',
        total: '—',
      ),
      EstadoMesa.ocupada => SalonTableViewData(
        id: table.id,
        name: table.nombre,
        status: SalonTableStatus.busy,
        rate: rateCents,
        rateName: rateName,
        primary: 'Ocupada',
        secondary: rateName,
        total: '—',
      ),
    };
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.tables,
    required this.filter,
    required this.onFilter,
    required this.onSearch,
    required this.onRefresh,
  });

  final List<Mesa> tables;
  final EstadoMesa? filter;
  final ValueChanged<EstadoMesa?> onFilter;
  final ValueChanged<String> onSearch;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final busy = tables.where((t) => t.estado == EstadoMesa.ocupada).length;
    final free = tables.where((t) => t.estado == EstadoMesa.libre).length;
    final reserved = tables
        .where((t) => t.estado == EstadoMesa.reservada)
        .length;

    final counts = Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.xs,
      children: [
        _Meta(value: '$busy', label: busy == 1 ? 'ocupada' : 'ocupadas'),
        _Meta(value: '$free', label: free == 1 ? 'libre' : 'libres'),
        _Meta(
          value: '$reserved',
          label: reserved == 1 ? 'reservada' : 'reservadas',
        ),
      ],
    );

    final filters = Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        AppFilterChip(
          label: 'Todas',
          active: filter == null,
          onTap: () => onFilter(null),
        ),
        AppFilterChip(
          label: 'Libres',
          active: filter == EstadoMesa.libre,
          onTap: () => onFilter(EstadoMesa.libre),
        ),
        AppFilterChip(
          label: 'Ocupadas',
          active: filter == EstadoMesa.ocupada,
          onTap: () => onFilter(EstadoMesa.ocupada),
        ),
        AppFilterChip(
          label: 'Reservadas',
          active: filter == EstadoMesa.reservada,
          onTap: () => onFilter(EstadoMesa.reservada),
        ),
        AppFilterChip(
          label: 'Mantenimiento',
          active: filter == EstadoMesa.mantenimiento,
          onTap: () => onFilter(EstadoMesa.mantenimiento),
        ),
      ],
    );

    final search = SizedBox(
      height: 44,
      child: TextField(
        onChanged: onSearch,
        style: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.ink,
        ),
        decoration: InputDecoration(
          hintText: 'Buscar mesa...',
          hintStyle: AppTypography.textTheme.bodyMedium?.copyWith(
            color: AppColors.muted,
          ),
          prefixIcon: const Icon(
            Icons.search,
            size: 18,
            color: AppColors.muted,
          ),
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: EdgeInsets.zero,
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.line),
            borderRadius: AppRadius.smAll,
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.brass),
            borderRadius: AppRadius.smAll,
          ),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 640;
        return Column(
          children: [
            if (compact) ...[
              SizedBox(
                width: double.infinity,
                child: Text(
                  'MESAS',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.textTheme.displayMedium?.copyWith(
                    color: AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(child: counts),
                  IconButton(
                    tooltip: 'Actualizar salón',
                    onPressed: onRefresh,
                    icon: const Icon(Icons.refresh, size: 20),
                    color: AppColors.muted,
                  ),
                ],
              ),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      'MESAS',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.textTheme.displayMedium?.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  counts,
                  const SizedBox(width: AppSpacing.sm),
                  IconButton(
                    tooltip: 'Actualizar salón',
                    onPressed: onRefresh,
                    icon: const Icon(Icons.refresh, size: 20),
                    color: AppColors.muted,
                  ),
                ],
              ),
            const SizedBox(height: AppSpacing.lg),
            if (compact) ...[
              filters,
              const SizedBox(height: AppSpacing.md),
              SizedBox(width: double.infinity, child: search),
            ] else
              Row(
                children: [
                  Expanded(child: filters),
                  const SizedBox(width: AppSpacing.lg),
                  SizedBox(width: 260, child: search),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          value,
          style: AppTypography.textTheme.titleMedium?.copyWith(
            color: AppColors.ink,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(
          label,
          style: AppTypography.textTheme.bodyMedium?.copyWith(
            color: AppColors.muted,
          ),
        ),
      ],
    );
  }
}

String _formatDuration(int seconds) {
  final hours = seconds ~/ 3600;
  final minutes = (seconds % 3600) ~/ 60;
  final rest = seconds % 60;
  return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${rest.toString().padLeft(2, '0')}';
}

String _formatMinutes(int minutes) {
  if (minutes < 60) return '${minutes}m';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  return rest == 0 ? '${hours}h' : '${hours}h ${rest}m';
}
