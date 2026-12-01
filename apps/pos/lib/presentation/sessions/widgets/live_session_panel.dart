import 'package:flutter/material.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/entities/sesion_juego.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';
import 'package:pos/presentation/shared/widgets/app_button.dart';

class LiveSessionPanel extends StatelessWidget {
  const LiveSessionPanel({
    required this.table,
    required this.rate,
    required this.detail,
    required this.quote,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onChangeTable,
    required this.onFinish,
    super.key,
  });

  final Mesa table;
  final Tarifa? rate;
  final SesionDetalle? detail;
  final SessionQuote? quote;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onChangeTable;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: AppRadius.mdAll,
        boxShadow: [
          BoxShadow(color: AppColors.line, offset: Offset(8, 8), blurRadius: 0),
        ],
      ),
      child: ClipRRect(
        borderRadius: AppRadius.mdAll,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.lineStrong),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(height: 6, color: AppColors.brass),
              detail == null
                  ? _EmptyTablePanel(table: table, rate: rate, onStart: onStart)
                  : _ActiveSessionPanel(
                      table: table,
                      rate: rate,
                      detail: detail!,
                      quote:
                          quote ??
                          Pricing.quote(detail!, DateTime.now().toUtc()),
                      onPause: onPause,
                      onResume: onResume,
                      onChangeTable: onChangeTable,
                      onFinish: onFinish,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyTablePanel extends StatelessWidget {
  const _EmptyTablePanel({
    required this.table,
    required this.rate,
    required this.onStart,
  });

  final Mesa table;
  final Tarifa? rate;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final maintenance = table.estado == EstadoMesa.mantenimiento;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            maintenance ? 'MESA FUERA DE SERVICIO' : 'MESA DISPONIBLE',
            style: AppTypography.textTheme.labelSmall?.copyWith(
              color: maintenance ? AppColors.clay : AppColors.muted,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            table.nombre.toUpperCase(),
            style: AppTypography.textTheme.headlineMedium?.copyWith(
              color: AppColors.ink,
            ),
          ),
          Text(
            rate == null
                ? 'Sin tarifa'
                : '${Money(rate!.precioHora).formatted} / hora · ${rate!.nombre}',
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (maintenance) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.brassSoft,
                border: const Border(
                  left: BorderSide(color: AppColors.brass, width: 2),
                ),
                borderRadius: AppRadius.xsAll,
              ),
              child: Text(
                'Revisa la incidencia antes de habilitar la mesa.',
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.inkSoft,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ] else
            const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: maintenance ? 'Mesa no disponible' : 'Abrir ${table.nombre}',
            onPressed: maintenance ? null : onStart,
          ),
        ],
      ),
    );
  }
}

class _ActiveSessionPanel extends StatelessWidget {
  const _ActiveSessionPanel({
    required this.table,
    required this.rate,
    required this.detail,
    required this.quote,
    required this.onPause,
    required this.onResume,
    required this.onChangeTable,
    required this.onFinish,
  });

  final Mesa table;
  final Tarifa? rate;
  final SesionDetalle detail;
  final SessionQuote quote;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onChangeTable;
  final VoidCallback onFinish;

  SesionJuego get session => detail.sesion;

  @override
  Widget build(BuildContext context) {
    final paused = session.estaPausada;
    final limitSeconds = Pricing.limitSeconds(session);
    final remainingSeconds = limitSeconds == null
        ? null
        : limitSeconds - quote.seconds;
    final limitColor = remainingSeconds == null
        ? AppColors.muted
        : remainingSeconds <= 0
        ? AppColors.red
        : remainingSeconds <= 300
        ? AppColors.brass
        : AppColors.muted;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CUENTA DE MESA',
                          style: AppTypography.textTheme.bodySmall?.copyWith(
                            color: AppColors.muted,
                            fontWeight: FontWeight.w600,
                            letterSpacing: .4,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          table.nombre.toUpperCase(),
                          style: AppTypography.textTheme.headlineMedium
                              ?.copyWith(color: AppColors.ink),
                        ),
                        Text(
                          '${Money(session.precioHora).formatted} / hora · ${rate?.nombre ?? ''}',
                          style: AppTypography.textTheme.bodyMedium?.copyWith(
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: paused ? AppColors.slateSoft : AppColors.brassSoft,
                      border: Border.all(
                        color: paused ? AppColors.slate : AppColors.brass,
                      ),
                      borderRadius: AppRadius.xsAll,
                    ),
                    child: Text(
                      paused ? 'EN PAUSA' : 'EN JUEGO',
                      style: AppTypography.textTheme.bodySmall?.copyWith(
                        color: paused ? AppColors.slate : AppColors.brassBright,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _formatSeconds(quote.seconds),
                        style: AppTypography.textTheme.displayMedium?.copyWith(
                          fontFamily: AppTypography.fontMono,
                          fontSize: 38,
                          color: AppColors.ink,
                          letterSpacing: -2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          session.modalidad == ModalidadSesion.tiempoDefinido &&
                                  session.minutosContratados != null
                              ? 'FIJO · ${session.minutosContratados} MIN'
                              : session.modalidad.label.toUpperCase(),
                          style: AppTypography.textTheme.bodySmall?.copyWith(
                            color: AppColors.muted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (remainingSeconds != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            remainingSeconds <= 0
                                ? (paused
                                      ? 'CUMPLIDO · EN PAUSA'
                                      : 'CUMPLIDO +${_formatSeconds(-remainingSeconds)}')
                                : 'RESTAN ${_formatSeconds(remainingSeconds)}',
                            style: AppTypography.textTheme.bodySmall?.copyWith(
                              color: limitColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  AppButton(
                    label: paused ? 'Reanudar' : 'Pausar',
                    icon: paused ? Icons.play_arrow : Icons.pause,
                    variant: AppButtonVariant.secondary,
                    onPressed: paused ? onResume : onPause,
                  ),
                  AppButton(
                    label: 'Cambiar mesa',
                    icon: Icons.swap_horiz,
                    variant: AppButtonVariant.secondary,
                    onPressed: paused ? null : onChangeTable,
                  ),
                  AppButton(label: 'Finalizar', onPressed: onFinish),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: AppColors.line),
        SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              _Line(
                label: 'Tiempo · ${quote.minutes} min',
                value: Money(quote.timeCents).formatted,
              ),
              const Divider(color: AppColors.line),
              _Line(
                label: 'Total de tiempo',
                value: Money(quote.timeCents).formatted,
                total: true,
              ),
              const SizedBox(height: AppSpacing.md),
              _BreakdownRow(
                label: 'Inicio',
                value: _formatTime(session.iniciadaEn),
              ),
              _BreakdownRow(label: 'Modalidad', value: session.modalidad.label),
              if (session.modalidad == ModalidadSesion.tiempoDefinido &&
                  session.minutosContratados != null)
                _BreakdownRow(
                  label: 'Tiempo contratado',
                  value: '${session.minutosContratados} min',
                ),
              _BreakdownRow(
                label: 'Tarifa',
                value: '${Money(session.precioHora).formatted} / hora',
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: const BoxDecoration(
            color: AppColors.surface2,
            border: Border(top: BorderSide(color: AppColors.lineStrong)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TOTAL A COBRAR',
                      style: AppTypography.textTheme.bodySmall?.copyWith(
                        color: AppColors.muted,
                        fontWeight: FontWeight.w600,
                        letterSpacing: .4,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      Money(quote.timeCents).formatted,
                      style: AppTypography.textTheme.headlineMedium?.copyWith(
                        fontFamily: AppTypography.fontMono,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              AppButton(label: 'Finalizar cuenta', onPressed: onFinish),
            ],
          ),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value, this.total = false});

  final String label;
  final String value;
  final bool total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: total ? AppColors.ink : AppColors.inkSoft,
                fontWeight: total ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          Text(
            value,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              fontFamily: AppTypography.fontMono,
              color: AppColors.ink,
              fontWeight: total ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.muted,
              ),
            ),
          ),
          Text(
            value,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: AppColors.inkSoft,
            ),
          ),
        ],
      ),
    );
  }
}

String _formatSeconds(int seconds) {
  final hours = seconds ~/ 3600;
  final minutes = (seconds % 3600) ~/ 60;
  final rest = seconds % 60;
  return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${rest.toString().padLeft(2, '0')}';
}

String _formatTime(DateTime value) {
  final local = value.toLocal();
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final suffix = local.hour >= 12 ? 'p. m.' : 'a. m.';
  return '$hour:$minute $suffix';
}
