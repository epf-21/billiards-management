import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/history/entities/history_filter.dart';
import 'package:pos/domain/history/entities/history_sale.dart';
import 'package:pos/domain/history/entities/history_session.dart';
import 'package:pos/domain/sales/entities/estado_venta.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/history/providers/history_providers.dart';
import 'package:pos/presentation/shared/widgets/app_card.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_page_header.dart';
import 'package:pos/presentation/shared/widgets/app_status_badge.dart';

enum _HistorySection { sales, sessions }

enum _RangePreset { today, week, month, custom }

class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  final _search = TextEditingController();
  Timer? _searchTimer;
  _HistorySection _section = _HistorySection.sales;
  _RangePreset _preset = _RangePreset.week;
  late DateTimeRange _range = _presetRange(_RangePreset.week);

  @override
  void dispose() {
    _searchTimer?.cancel();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider);
    if (user == null) return const SizedBox.shrink();
    final narrow = MediaQuery.sizeOf(context).width < 700;
    final pagePadding = narrow ? AppSpacing.lg : AppSpacing.xl;
    final filter = HistoryFilter(
      from: _range.start,
      to: _range.end,
      query: _search.text.trim(),
      userId: user.esAdministrador ? null : user.id,
    );
    final history = ref.watch(historyProvider(filter));
    final data = history.valueOrNull;

    return Padding(
      padding: EdgeInsets.all(pagePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppPageHeader(
            title: 'Historial',
            subtitle: user.esAdministrador
                ? 'Todas las ventas y atenciones de mesa del establecimiento.'
                : 'Tus ventas y atenciones de mesa.',
          ),
          const SizedBox(height: AppSpacing.lg),
          _Controls(
            section: _section,
            preset: _preset,
            range: _range,
            search: _search,
            salesCount: data?.sales.length,
            sessionsCount: data?.sessions.length,
            onSection: (value) => setState(() => _section = value),
            onPreset: _selectPreset,
            onCustomRange: _pickRange,
            onSearch: _onSearch,
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: history.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => AppEmptyState(
                title: 'No se pudo cargar el historial',
                message: error.toString(),
                icon: Icons.history,
              ),
              data: (result) => _section == _HistorySection.sales
                  ? _SalesList(sales: result.sales)
                  : _SessionsList(sessions: result.sessions),
            ),
          ),
        ],
      ),
    );
  }

  void _onSearch(String value) {
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 280), () {
      if (mounted) setState(() {});
    });
  }

  void _selectPreset(_RangePreset preset) {
    if (preset == _RangePreset.custom) {
      _pickRange();
      return;
    }
    setState(() {
      _preset = preset;
      _range = _presetRange(preset);
    });
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime(now.year, now.month, now.day),
      initialDateRange: _range,
      helpText: 'Filtrar historial por fechas',
      cancelText: 'Cancelar',
      confirmText: 'Aplicar',
      saveText: 'Aplicar',
    );
    if (picked == null || !mounted) return;
    setState(() {
      _preset = _RangePreset.custom;
      _range = picked;
    });
  }

  DateTimeRange _presetRange(_RangePreset preset) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return switch (preset) {
      _RangePreset.today => DateTimeRange(start: today, end: today),
      _RangePreset.week => DateTimeRange(
        start: today.subtract(const Duration(days: 6)),
        end: today,
      ),
      _RangePreset.month => DateTimeRange(
        start: DateTime(today.year, today.month),
        end: today,
      ),
      _RangePreset.custom => _range,
    };
  }
}

class _Controls extends StatelessWidget {
  const _Controls({
    required this.section,
    required this.preset,
    required this.range,
    required this.search,
    required this.salesCount,
    required this.sessionsCount,
    required this.onSection,
    required this.onPreset,
    required this.onCustomRange,
    required this.onSearch,
  });

  final _HistorySection section;
  final _RangePreset preset;
  final DateTimeRange range;
  final TextEditingController search;
  final int? salesCount;
  final int? sessionsCount;
  final ValueChanged<_HistorySection> onSection;
  final ValueChanged<_RangePreset> onPreset;
  final VoidCallback onCustomRange;
  final ValueChanged<String> onSearch;

  @override
  Widget build(BuildContext context) {
    final tabs = _SectionSwitch(
      section: section,
      salesCount: salesCount,
      sessionsCount: sessionsCount,
      onChanged: onSection,
    );
    final presets = Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _PresetChip(
          label: 'Hoy',
          active: preset == _RangePreset.today,
          onTap: () => onPreset(_RangePreset.today),
        ),
        _PresetChip(
          label: '7 días',
          active: preset == _RangePreset.week,
          onTap: () => onPreset(_RangePreset.week),
        ),
        _PresetChip(
          label: '30 días',
          active: preset == _RangePreset.month,
          onTap: () => onPreset(_RangePreset.month),
        ),
        _PresetChip(
          label: 'Elegir fechas',
          active: preset == _RangePreset.custom,
          icon: Icons.calendar_month_outlined,
          onTap: onCustomRange,
        ),
        if (preset == _RangePreset.custom)
          Text(
            '${_date(range.start)} — ${_date(range.end)}',
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
            ),
          ),
      ],
    );
    final searchField = SizedBox(
      height: 44,
      child: TextField(
        controller: search,
        onChanged: onSearch,
        style: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.ink,
        ),
        decoration: InputDecoration(
          hintText: 'Buscar producto, mesa, cajero o #...',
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
        final compact = constraints.maxWidth < 760;
        if (compact) {
          return Column(
            children: [
              tabs,
              const SizedBox(height: AppSpacing.md),
              Align(alignment: Alignment.centerLeft, child: presets),
              const SizedBox(height: AppSpacing.md),
              SizedBox(width: double.infinity, child: searchField),
            ],
          );
        }
        if (constraints.maxWidth >= 1200) {
          return Row(
            children: [
              SizedBox(width: 280, child: tabs),
              const SizedBox(width: AppSpacing.lg),
              Expanded(child: presets),
              const SizedBox(width: AppSpacing.lg),
              SizedBox(width: 330, child: searchField),
            ],
          );
        }
        return Column(
          children: [
            Row(
              children: [
                SizedBox(width: 280, child: tabs),
                const SizedBox(width: AppSpacing.lg),
                Expanded(child: presets),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Align(
              alignment: Alignment.centerRight,
              child: SizedBox(width: 330, child: searchField),
            ),
          ],
        );
      },
    );
  }
}

class _SectionSwitch extends StatelessWidget {
  const _SectionSwitch({
    required this.section,
    required this.salesCount,
    required this.sessionsCount,
    required this.onChanged,
  });

  final _HistorySection section;
  final int? salesCount;
  final int? sessionsCount;
  final ValueChanged<_HistorySection> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: AppRadius.smAll,
      ),
      child: Row(
        children: [
          Expanded(
            child: _SectionButton(
              label: 'Ventas',
              count: salesCount,
              selected: section == _HistorySection.sales,
              onTap: () => onChanged(_HistorySection.sales),
            ),
          ),
          Expanded(
            child: _SectionButton(
              label: 'Mesas',
              count: sessionsCount,
              selected: section == _HistorySection.sessions,
              onTap: () => onChanged(_HistorySection.sessions),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionButton extends StatelessWidget {
  const _SectionButton({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int? count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.xsAll,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: selected ? AppColors.felt800 : Colors.transparent,
          borderRadius: AppRadius.xsAll,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: AppTypography.textTheme.labelLarge?.copyWith(
                color: selected ? AppColors.parchment : AppColors.inkSoft,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: AppSpacing.xs),
              Text(
                '$count',
                style: AppTypography.textTheme.labelSmall?.copyWith(
                  color: selected
                      ? AppColors.parchment.withValues(alpha: .68)
                      : AppColors.muted,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.active,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.smAll,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: active ? AppColors.felt800 : AppColors.surface,
          border: Border.all(
            color: active ? AppColors.felt800 : AppColors.line,
          ),
          borderRadius: AppRadius.smAll,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 15,
                color: active ? AppColors.parchment : AppColors.inkSoft,
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label,
              style: AppTypography.textTheme.bodySmall?.copyWith(
                color: active ? AppColors.parchment : AppColors.inkSoft,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SalesList extends StatelessWidget {
  const _SalesList({required this.sales});

  final List<HistorySale> sales;

  @override
  Widget build(BuildContext context) {
    if (sales.isEmpty) {
      return const AppEmptyState(
        title: 'Sin ventas',
        message: 'No hay ventas que coincidan con el filtro.',
        icon: Icons.receipt_long_outlined,
      );
    }
    return AppCard(
      padding: EdgeInsets.zero,
      child: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.sm),
        itemCount: sales.length,
        separatorBuilder: (_, _) =>
            const Divider(height: 1, color: AppColors.line),
        itemBuilder: (_, index) => _SaleRow(sale: sales[index]),
      ),
    );
  }
}

class _SaleRow extends StatelessWidget {
  const _SaleRow({required this.sale});

  final HistorySale sale;

  @override
  Widget build(BuildContext context) {
    final color = switch (sale.estado) {
      EstadoVenta.pagada => AppColors.green,
      EstadoVenta.pendiente => AppColors.brass,
      EstadoVenta.anulada => AppColors.red,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          _HistoryIcon(icon: Icons.receipt_long_outlined, color: color),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      'Venta #${sale.id}',
                      style: AppTypography.textTheme.titleMedium?.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                    AppStatusBadge(label: sale.estado.name, color: color),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${_dateTime(sale.creadoEn)} · ${sale.cajero}',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
                Text(
                  sale.detalle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Text(
            Money(sale.total).formatted,
            style: AppTypography.textTheme.titleMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionsList extends StatelessWidget {
  const _SessionsList({required this.sessions});

  final List<HistorySession> sessions;

  @override
  Widget build(BuildContext context) {
    if (sessions.isEmpty) {
      return const AppEmptyState(
        title: 'Sin atenciones de mesa',
        message: 'No hay mesas que coincidan con el filtro.',
        icon: Icons.table_restaurant_outlined,
      );
    }
    return AppCard(
      padding: EdgeInsets.zero,
      child: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.sm),
        itemCount: sessions.length,
        separatorBuilder: (_, _) =>
            const Divider(height: 1, color: AppColors.line),
        itemBuilder: (_, index) => _SessionRow(session: sessions[index]),
      ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.session});

  final HistorySession session;

  @override
  Widget build(BuildContext context) {
    final color = switch (session.estado) {
      EstadoSesion.activa => AppColors.green,
      EstadoSesion.enPausa => AppColors.brass,
      EstadoSesion.finalizada => AppColors.muted,
    };
    final end = session.finalizadaEn ?? DateTime.now().toUtc();
    final duration = _duration(session.iniciadaEn, end);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          _HistoryIcon(icon: Icons.table_restaurant_outlined, color: color),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      session.mesa,
                      style: AppTypography.textTheme.titleMedium?.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                    AppStatusBadge(
                      label: _sessionStatus(session.estado),
                      color: color,
                    ),
                    if (session.estadoCuenta != null)
                      AppStatusBadge(
                        label: session.estadoCuenta!,
                        color: session.estadoCuenta == 'pagada'
                            ? AppColors.green
                            : AppColors.brass,
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${_dateTime(session.iniciadaEn)} · ${session.cajero}',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
                Text(
                  'Duración $duration · ${Money(session.precioHora).formatted}/h',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Text(
            session.montoCuenta == null
                ? 'En curso'
                : Money(session.montoCuenta!).formatted,
            style: AppTypography.textTheme.titleMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryIcon extends StatelessWidget {
  const _HistoryIcon({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: .09),
        borderRadius: AppRadius.smAll,
        border: Border.all(color: color.withValues(alpha: .2)),
      ),
      child: Icon(icon, size: 18, color: color),
    );
  }
}

String _date(DateTime value) => DateFormat('dd/MM/yyyy').format(value);
String _dateTime(DateTime value) =>
    DateFormat('dd/MM/yyyy HH:mm').format(value.toLocal());
String _sessionStatus(EstadoSesion estado) => switch (estado) {
  EstadoSesion.activa => 'Activa',
  EstadoSesion.enPausa => 'En pausa',
  EstadoSesion.finalizada => 'Finalizada',
};
String _duration(DateTime start, DateTime end) {
  final minutes = end.difference(start).inMinutes;
  if (minutes < 60) return '$minutes min';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  return rest == 0 ? '${hours}h' : '${hours}h ${rest}m';
}
