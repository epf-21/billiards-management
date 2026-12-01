import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/reports/entities/report_close.dart';
import 'package:pos/domain/reports/entities/report_filter.dart';
import 'package:pos/domain/reports/entities/report_sale.dart';
import 'package:pos/domain/reports/entities/report_shift.dart';
import 'package:pos/domain/reports/entities/report_summary.dart';
import 'package:pos/infrastructure/reports/pdf/report_pdf_actions.dart';
import 'package:pos/infrastructure/reports/pdf/report_pdf_builder.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/history/widgets/date_range_dialog.dart';
import 'package:pos/presentation/reports/providers/report_providers.dart';
import 'package:pos/presentation/shared/widgets/app_button.dart';
import 'package:pos/presentation/shared/widgets/app_card.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_filter_chip.dart';
import 'package:pos/presentation/shared/widgets/app_page_header.dart';

enum _ReportSection { summary, close, tickets }

enum _RangePreset { today, week, month, custom }

class ReportsPage extends ConsumerStatefulWidget {
  const ReportsPage({super.key});

  @override
  ConsumerState<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends ConsumerState<ReportsPage> {
  _ReportSection _section = _ReportSection.summary;
  _RangePreset _preset = _RangePreset.today;
  late DateTimeRange _range = _presetRange(_RangePreset.today);
  int? _shiftId;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider);
    if (user == null) return const SizedBox.shrink();
    final narrow = MediaQuery.sizeOf(context).width < 700;
    final pagePadding = narrow ? AppSpacing.lg : AppSpacing.xl;
    final scope = ReportFilter(
      from: _range.start,
      to: _range.end,
      userId: user.esAdministrador ? null : user.id,
    );
    final shifts = ref.watch(reportShiftsProvider(scope));
    final availableShifts = shifts.valueOrNull ?? const <ReportShift>[];
    final effectiveShiftId =
        _shiftId != null && availableShifts.any((shift) => shift.id == _shiftId)
        ? _shiftId
        : null;
    final filter = scope.copyWith(shiftId: effectiveShiftId);

    return Padding(
      padding: EdgeInsets.all(pagePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppPageHeader(
            title: 'Reportes',
            subtitle: user.esAdministrador
                ? 'Resumen completo del establecimiento.'
                : 'Resumen de tus turnos.',
            trailing: AppButton(
              label: 'Exportar PDF',
              icon: Icons.picture_as_pdf_outlined,
              onPressed: () => _exportSummary(filter),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _Filters(
            section: _section,
            preset: _preset,
            range: _range,
            shiftId: effectiveShiftId,
            shifts: availableShifts,
            onSection: (value) => setState(() => _section = value),
            onPreset: _selectPreset,
            onCustomRange: _pickRange,
            onShift: (value) => setState(() => _shiftId = value),
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: switch (_section) {
              _ReportSection.summary => _SummaryView(filter: filter),
              _ReportSection.close => _CloseView(filter: filter),
              _ReportSection.tickets => _TicketsView(filter: filter),
            },
          ),
        ],
      ),
    );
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
    final picked = await DateRangeDialog.show(
      context,
      initialRange: _range,
      firstDate: DateTime(2024),
      lastDate: DateTime(now.year, now.month, now.day),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _preset = _RangePreset.custom;
      _range = picked;
    });
  }

  Future<void> _exportSummary(ReportFilter filter) async {
    try {
      final summary = await ref.read(reportSummaryProvider(filter).future);
      final close = filter.shiftId == null
          ? null
          : await ref.read(reportCloseProvider(filter).future);
      final bytes = await ReportPdfBuilder.summary(
        summary,
        filter,
        close: close,
      );
      await ReportPdfActions.share(
        bytes,
        'reporte-${DateFormat('yyyyMMdd').format(filter.from)}.pdf',
      );
    } catch (error) {
      _message('No se pudo exportar el PDF: $error', error: true);
    }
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
        start: today.subtract(const Duration(days: 29)),
        end: today,
      ),
      _RangePreset.custom => _range,
    };
  }

  void _message(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? AppColors.red : AppColors.felt800,
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  const _Filters({
    required this.section,
    required this.preset,
    required this.range,
    required this.shiftId,
    required this.shifts,
    required this.onSection,
    required this.onPreset,
    required this.onCustomRange,
    required this.onShift,
  });

  final _ReportSection section;
  final _RangePreset preset;
  final DateTimeRange range;
  final int? shiftId;
  final List<ReportShift> shifts;
  final ValueChanged<_ReportSection> onSection;
  final ValueChanged<_RangePreset> onPreset;
  final VoidCallback onCustomRange;
  final ValueChanged<int?> onShift;

  @override
  Widget build(BuildContext context) {
    final sections = Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        AppFilterChip(
          label: 'Resumen',
          active: section == _ReportSection.summary,
          onTap: () => onSection(_ReportSection.summary),
        ),
        AppFilterChip(
          label: 'Cierre',
          active: section == _ReportSection.close,
          onTap: () => onSection(_ReportSection.close),
        ),
        AppFilterChip(
          label: 'Tickets',
          active: section == _ReportSection.tickets,
          onTap: () => onSection(_ReportSection.tickets),
        ),
      ],
    );
    final ranges = Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        AppFilterChip(
          label: 'Hoy',
          active: preset == _RangePreset.today,
          onTap: () => onPreset(_RangePreset.today),
        ),
        AppFilterChip(
          label: '7 días',
          active: preset == _RangePreset.week,
          onTap: () => onPreset(_RangePreset.week),
        ),
        AppFilterChip(
          label: '30 días',
          active: preset == _RangePreset.month,
          onTap: () => onPreset(_RangePreset.month),
        ),
        AppFilterChip(
          label: 'Elegir fechas',
          active: preset == _RangePreset.custom,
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
    final shiftDropdown = SizedBox(
      height: 44,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.line),
          borderRadius: AppRadius.smAll,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int?>(
            value: shiftId,
            isExpanded: true,
            hint: const Text('Todos los turnos'),
            items: [
              const DropdownMenuItem<int?>(
                value: null,
                child: Text('Todos los turnos'),
              ),
              for (final shift in shifts)
                DropdownMenuItem<int?>(
                  value: shift.id,
                  child: Text(
                    '#${shift.id} · ${shift.userName} · ${_date(shift.openedAt)}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: onShift,
          ),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 900;
        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sections,
              const SizedBox(height: AppSpacing.md),
              ranges,
              const SizedBox(height: AppSpacing.md),
              SizedBox(width: double.infinity, child: shiftDropdown),
            ],
          );
        }
        return Column(
          children: [
            Row(
              children: [
                sections,
                const Spacer(),
                SizedBox(width: 320, child: shiftDropdown),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Align(alignment: Alignment.centerLeft, child: ranges),
          ],
        );
      },
    );
  }
}

class _SummaryView extends ConsumerWidget {
  const _SummaryView({required this.filter});

  final ReportFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(reportSummaryProvider(filter));
    return summary.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudo cargar el resumen',
        message: error.toString(),
        icon: Icons.bar_chart_rounded,
      ),
      data: (data) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SummaryMetrics(summary: data),
            const SizedBox(height: AppSpacing.xl),
            LayoutBuilder(
              builder: (context, constraints) {
                final payments = _PaymentMix(summary: data);
                final hours = _HourlyChart(summary: data);
                if (constraints.maxWidth < 900) {
                  return Column(
                    children: [
                      payments,
                      const SizedBox(height: AppSpacing.xl),
                      hours,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: payments),
                    const SizedBox(width: AppSpacing.xl),
                    Expanded(child: hours),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.xl),
            _TopProducts(summary: data),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetrics extends StatelessWidget {
  const _SummaryMetrics({required this.summary});

  final ReportSummary summary;

  @override
  Widget build(BuildContext context) {
    final metrics = [
      ('Total cobrado', summary.totalCents),
      ('Tiempo cobrado', summary.timeCents),
      ('Productos cobrados', summary.productCents),
      ('Descuentos', summary.discountsCents),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900 ? 4 : 2;
        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
          childAspectRatio: columns == 4 ? 3.2 : 2.2,
          children: [
            for (final metric in metrics)
              AppCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      metric.$1.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.textTheme.labelSmall?.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        Money(metric.$2).formatted,
                        style: AppTypography.textTheme.headlineMedium?.copyWith(
                          color: AppColors.ink,
                          fontFamily: AppTypography.fontMono,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _PaymentMix extends StatelessWidget {
  const _PaymentMix({required this.summary});

  final ReportSummary summary;

  @override
  Widget build(BuildContext context) {
    final total = summary.totalCents;
    final rows = [
      ('Efectivo', summary.cashCents, AppColors.green),
      ('QR', summary.qrCents, AppColors.brass),
      ('Transferencia', summary.transferCents, AppColors.slate),
    ];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BoardTitle(
            title: 'Cobros por método',
            trailing:
                'Ticket prom. ${Money(summary.averageTicketCents).formatted}',
          ),
          const SizedBox(height: AppSpacing.lg),
          for (final row in rows) ...[
            _BarRow(label: row.$1, value: row.$2, total: total, color: row.$3),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow({
    required this.label,
    required this.value,
    required this.total,
    required this.color,
  });

  final String label;
  final int value;
  final int total;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : value / total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTypography.textTheme.bodyMedium?.copyWith(
                  color: AppColors.inkSoft,
                ),
              ),
            ),
            Text(
              Money(value).formatted,
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: AppRadius.smAll,
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 7,
            backgroundColor: AppColors.line,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}

class _HourlyChart extends StatelessWidget {
  const _HourlyChart({required this.summary});

  final ReportSummary summary;

  @override
  Widget build(BuildContext context) {
    final byHour = {
      for (final hour in summary.hours) hour.hour: hour.amountCents,
    };
    final max = summary.hours.fold<int>(
      0,
      (value, hour) => hour.amountCents > value ? hour.amountCents : value,
    );
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _BoardTitle(title: 'Cobros por hora'),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var hour = 0; hour < 24; hour++) ...[
                  Expanded(
                    child: Tooltip(
                      message:
                          '${hour.toString().padLeft(2, '0')}:00 · ${Money(byHour[hour] ?? 0).formatted}',
                      child: Container(
                        height: max == 0
                            ? 2
                            : 8 + (byHour[hour] ?? 0) / max * (150 - 8),
                        margin: const EdgeInsets.symmetric(horizontal: 1),
                        decoration: BoxDecoration(
                          color: byHour[hour] == null
                              ? AppColors.line
                              : AppColors.brass,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Text('00', style: _axisStyle),
              const Spacer(),
              Text('06', style: _axisStyle),
              const Spacer(),
              Text('12', style: _axisStyle),
              const Spacer(),
              Text('18', style: _axisStyle),
              const Spacer(),
              Text('23', style: _axisStyle),
            ],
          ),
        ],
      ),
    );
  }

  TextStyle? get _axisStyle =>
      AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.muted);
}

class _TopProducts extends StatelessWidget {
  const _TopProducts({required this.summary});

  final ReportSummary summary;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _BoardTitle(title: 'Productos más vendidos'),
          const SizedBox(height: AppSpacing.md),
          if (summary.products.isEmpty)
            Text(
              'Sin ventas de productos en el rango.',
              style: AppTypography.textTheme.bodySmall?.copyWith(
                color: AppColors.muted,
              ),
            )
          else
            for (var index = 0; index < summary.products.length; index++) ...[
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    child: Text(
                      '${index + 1}.',
                      style: AppTypography.textTheme.bodySmall?.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      summary.products[index].name,
                      style: AppTypography.textTheme.bodyMedium?.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  Text(
                    '${summary.products[index].quantity} u.',
                    style: AppTypography.textTheme.bodySmall?.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Text(
                    Money(summary.products[index].amountCents).formatted,
                    style: AppTypography.textTheme.bodyMedium?.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const Divider(height: 1, color: AppColors.line),
            ],
        ],
      ),
    );
  }
}

class _CloseView extends ConsumerWidget {
  const _CloseView({required this.filter});

  final ReportFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (filter.shiftId == null) {
      return const AppEmptyState(
        title: 'Selecciona un turno',
        message: 'Elige un turno para ver su cierre de caja.',
        icon: Icons.lock_outline,
      );
    }
    final close = ref.watch(reportCloseProvider(filter));
    return close.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudo cargar el cierre',
        message: error.toString(),
        icon: Icons.lock_outline,
      ),
      data: (data) {
        if (data == null) {
          return const AppEmptyState(
            title: 'Turno no disponible',
            message: 'No tienes acceso a este turno o ya no existe.',
            icon: Icons.lock_outline,
          );
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BoardTitle(
                      title: 'Cierre de caja',
                      trailing: 'Turno #${data.shift.id}',
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _CloseLine(
                      label: 'Fondo de apertura',
                      value: data.openingCents,
                    ),
                    _CloseLine(label: 'Ingresos', value: data.incomeCents),
                    _CloseLine(label: 'Retiros', value: -data.withdrawalCents),
                    _CloseLine(label: 'Gastos', value: -data.expenseCents),
                    _CloseLine(label: 'Devoluciones', value: -data.refundCents),
                    const Divider(color: AppColors.lineStrong),
                    _CloseLine(
                      label: 'Efectivo esperado',
                      value: data.expectedCents,
                      strong: true,
                    ),
                    if (data.countedCents != null)
                      _CloseLine(
                        label: 'Efectivo contado',
                        value: data.countedCents!,
                      ),
                    if (data.differenceCents != null)
                      _CloseLine(
                        label: 'Diferencia',
                        value: data.differenceCents!,
                        strong: true,
                        color: data.differenceCents == 0
                            ? AppColors.green
                            : AppColors.red,
                      ),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Cobros: efectivo ${Money(data.cashCents).formatted} · QR ${Money(data.qrCents).formatted} · transferencia ${Money(data.transferCents).formatted}',
                            style: AppTypography.textTheme.bodySmall?.copyWith(
                              color: AppColors.muted,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        AppButton(
                          label: 'Imprimir cierre',
                          icon: Icons.print_outlined,
                          onPressed: () => _print(context, data),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _print(BuildContext context, ReportClose close) async {
    try {
      final bytes = await ReportPdfBuilder.close(close);
      await ReportPdfActions.print(bytes, 'cierre-${close.shift.id}.pdf');
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('No se pudo imprimir: $error')));
    }
  }
}

class _CloseLine extends StatelessWidget {
  const _CloseLine({
    required this.label,
    required this.value,
    this.strong = false,
    this.color,
  });

  final String label;
  final int value;
  final bool strong;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: strong ? AppColors.ink : AppColors.inkSoft,
                fontWeight: strong ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          Text(
            Money(value).formatted,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: color ?? AppColors.ink,
              fontFamily: AppTypography.fontMono,
              fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketsView extends ConsumerWidget {
  const _TicketsView({required this.filter});

  final ReportFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sales = ref.watch(reportSalesProvider(filter));
    return sales.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudieron cargar los tickets',
        message: error.toString(),
        icon: Icons.receipt_long_outlined,
      ),
      data: (items) {
        if (items.isEmpty) {
          return const AppEmptyState(
            title: 'Sin tickets',
            message: 'No hay ventas cobradas en el rango seleccionado.',
            icon: Icons.receipt_long_outlined,
          );
        }
        return SingleChildScrollView(
          child: AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final sale in items) ...[
                  _TicketRow(
                    sale: sale,
                    onPdf: () => _shareSale(context, sale),
                  ),
                  if (sale != items.last)
                    const Divider(height: 1, color: AppColors.line),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _shareSale(BuildContext context, ReportSale sale) async {
    try {
      final bytes = await ReportPdfBuilder.sale(sale);
      await ReportPdfActions.share(bytes, 'venta-${sale.id}.pdf');
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo generar el ticket: $error')),
      );
    }
  }
}

class _TicketRow extends StatelessWidget {
  const _TicketRow({required this.sale, required this.onPdf});

  final ReportSale sale;
  final VoidCallback onPdf;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.brassSoft,
              borderRadius: AppRadius.smAll,
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              size: 18,
              color: AppColors.brass,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Venta #${sale.id} · ${Money(sale.totalCents).formatted}',
                  style: AppTypography.textTheme.titleMedium?.copyWith(
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  '${_dateTime(sale.createdAt)} · ${sale.cashier} · ${sale.status}',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          AppButton(
            label: 'PDF',
            variant: AppButtonVariant.secondary,
            onPressed: onPdf,
          ),
        ],
      ),
    );
  }
}

class _BoardTitle extends StatelessWidget {
  const _BoardTitle({required this.title, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title.toUpperCase(),
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
              fontWeight: FontWeight.w600,
              letterSpacing: .4,
            ),
          ),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
            ),
          ),
      ],
    );
  }
}

String _date(DateTime value) =>
    DateFormat('dd/MM/yyyy').format(value.toLocal());

String _dateTime(DateTime value) =>
    DateFormat('dd/MM/yyyy HH:mm').format(value.toLocal());
