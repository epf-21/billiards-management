import 'package:flutter/material.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';

class DateRangeDialog {
  static Future<DateTimeRange?> show(
    BuildContext context, {
    required DateTimeRange initialRange,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    return showDialog<DateTimeRange>(
      context: context,
      builder: (_) => _DateRangeDialog(
        initialRange: initialRange,
        firstDate: firstDate,
        lastDate: lastDate,
      ),
    );
  }
}

class _DateRangeDialog extends StatefulWidget {
  const _DateRangeDialog({
    required this.initialRange,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTimeRange initialRange;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<_DateRangeDialog> createState() => _DateRangeDialogState();
}

class _DateRangeDialogState extends State<_DateRangeDialog> {
  late DateTime? _start = _dateOnly(widget.initialRange.start);
  late DateTime? _end = _dateOnly(widget.initialRange.end);
  late DateTime _visibleMonth = DateTime(
    widget.initialRange.start.year,
    widget.initialRange.start.month,
  );
  bool _pickingEnd = false;

  static DateTime _dateOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }

  void _selectDate(DateTime date) {
    final selected = _dateOnly(date);
    setState(() {
      if (_pickingEnd && _start != null) {
        if (selected.isBefore(_start!)) {
          _end = _start;
          _start = selected;
        } else {
          _end = selected;
        }
        _pickingEnd = false;
      } else {
        _start = selected;
        _end = null;
        _pickingEnd = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final canApply = _start != null && _end != null;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(AppSpacing.lg),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.lineStrong),
            boxShadow: const [
              BoxShadow(
                color: Color(0x55000000),
                offset: Offset(0, 16),
                blurRadius: 36,
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'ELEGIR FECHAS',
                          style: AppTypography.textTheme.headlineMedium
                              ?.copyWith(color: AppColors.ink),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Cerrar',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    _pickingEnd
                        ? 'Ahora toca la fecha final.'
                        : 'Toca la fecha inicial y luego la fecha final.',
                    style: AppTypography.textTheme.bodyMedium?.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _RangeCalendar(
                    start: _start,
                    end: _end,
                    visibleMonth: _visibleMonth,
                    firstDate: widget.firstDate,
                    lastDate: widget.lastDate,
                    onMonthChanged: (month) =>
                        setState(() => _visibleMonth = month),
                    onDateSelected: _selectDate,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancelar'),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      FilledButton(
                        onPressed: canApply
                            ? () => Navigator.of(
                                context,
                              ).pop(DateTimeRange(start: _start!, end: _end!))
                            : null,
                        child: const Text('Aplicar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RangeCalendar extends StatelessWidget {
  const _RangeCalendar({
    required this.start,
    required this.end,
    required this.visibleMonth,
    required this.firstDate,
    required this.lastDate,
    required this.onMonthChanged,
    required this.onDateSelected,
  });

  final DateTime? start;
  final DateTime? end;
  final DateTime visibleMonth;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onMonthChanged;
  final ValueChanged<DateTime> onDateSelected;

  static const _months = [
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre',
  ];

  @override
  Widget build(BuildContext context) {
    final firstOfMonth = DateTime(visibleMonth.year, visibleMonth.month);
    final daysInMonth = DateTime(
      visibleMonth.year,
      visibleMonth.month + 1,
      0,
    ).day;
    final leading = firstOfMonth.weekday - 1;
    final previousMonth = DateTime(visibleMonth.year, visibleMonth.month - 1);
    final nextMonth = DateTime(visibleMonth.year, visibleMonth.month + 1);
    final canGoPrevious = !DateTime(
      previousMonth.year,
      previousMonth.month,
    ).isBefore(DateTime(firstDate.year, firstDate.month));
    final canGoNext = !DateTime(
      nextMonth.year,
      nextMonth.month,
    ).isAfter(DateTime(lastDate.year, lastDate.month));

    return Column(
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'Mes anterior',
              onPressed: canGoPrevious
                  ? () => onMonthChanged(previousMonth)
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                '${_months[visibleMonth.month - 1]} ${visibleMonth.year}',
                textAlign: TextAlign.center,
                style: AppTypography.textTheme.titleMedium?.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Mes siguiente',
              onPressed: canGoNext ? () => onMonthChanged(nextMonth) : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        Row(
          children: [
            for (final day in const ['L', 'M', 'X', 'J', 'V', 'S', 'D'])
              Expanded(
                child: Text(
                  day,
                  textAlign: TextAlign.center,
                  style: AppTypography.textTheme.labelSmall?.copyWith(
                    color: AppColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        LayoutBuilder(
          builder: (context, constraints) {
            final cellSize = constraints.maxWidth / 7;
            return SizedBox(
              height: cellSize * 6,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 42,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final day = index - leading + 1;
                  if (day < 1 || day > daysInMonth) {
                    return const SizedBox.shrink();
                  }
                  final date = DateTime(
                    visibleMonth.year,
                    visibleMonth.month,
                    day,
                  );
                  final enabled =
                      !date.isBefore(_dateOnly(firstDate)) &&
                      !date.isAfter(_dateOnly(lastDate));
                  final isStart = start != null && _sameDay(date, start!);
                  final isEnd = end != null && _sameDay(date, end!);
                  final inRange =
                      start != null &&
                      end != null &&
                      date.isAfter(_dateOnly(start!)) &&
                      date.isBefore(_dateOnly(end!));
                  final isToday = _sameDay(date, DateTime.now());
                  final selected = isStart || isEnd;

                  return Padding(
                    padding: const EdgeInsets.all(1),
                    child: InkWell(
                      onTap: enabled ? () => onDateSelected(date) : null,
                      borderRadius: AppRadius.smAll,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.felt800
                              : inRange
                              ? AppColors.skySoft
                              : Colors.transparent,
                          shape: selected || inRange
                              ? BoxShape.circle
                              : BoxShape.rectangle,
                          borderRadius: selected || inRange
                              ? null
                              : AppRadius.smAll,
                          border: isToday && !selected
                              ? Border.all(color: AppColors.brass)
                              : null,
                        ),
                        child: Text(
                          '$day',
                          style: AppTypography.textTheme.bodyMedium?.copyWith(
                            color: !enabled
                                ? AppColors.muted.withValues(alpha: .35)
                                : selected
                                ? AppColors.parchment
                                : AppColors.ink,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  static DateTime _dateOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }

  static bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
