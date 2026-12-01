import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/cash/entities/cuenta_pendiente.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/domain/cash/entities/resumen_caja.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/domain/sales/entities/venta_pendiente.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/cash/widgets/close_shift_dialog.dart';
import 'package:pos/presentation/cash/widgets/movement_dialog.dart';
import 'package:pos/presentation/cash/widgets/open_shift_dialog.dart';
import 'package:pos/presentation/cash/widgets/payment_dialog.dart';
import 'package:pos/presentation/sales/providers/sale_providers.dart';
import 'package:pos/presentation/shared/widgets/app_button.dart';
import 'package:pos/presentation/shared/widgets/app_card.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_page_header.dart';

class CashPage extends ConsumerWidget {
  const CashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final narrow = MediaQuery.sizeOf(context).width < 700;
    final pagePadding = narrow ? AppSpacing.lg : AppSpacing.xl;
    final shift = ref.watch(currentShiftProvider);
    return shift.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudo cargar la caja',
        message: error.toString(),
        icon: Icons.point_of_sale_outlined,
      ),
      data: (current) {
        if (current == null) {
          return Padding(
            padding: EdgeInsets.all(pagePadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppPageHeader(
                  title: 'Caja',
                  subtitle: 'Sin turno abierto.',
                  trailing: AppButton(
                    label: 'Abrir turno',
                    icon: Icons.lock_open,
                    onPressed: () => _openShift(context, ref),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const Expanded(
                  child: AppEmptyState(
                    title: 'Caja cerrada',
                    message:
                        'Abre un turno con el fondo inicial para comenzar a cobrar cuentas y ventas.',
                    icon: Icons.lock_outline,
                  ),
                ),
              ],
            ),
          );
        }
        return _OpenCashView(shiftId: current.id);
      },
    );
  }

  Future<void> _openShift(BuildContext context, WidgetRef ref) async {
    final shift = await OpenShiftDialog.show(context);
    if (shift == null) return;
    ref.invalidate(currentShiftProvider);
  }
}

class _OpenCashView extends ConsumerWidget {
  const _OpenCashView({required this.shiftId});

  final int shiftId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final narrow = MediaQuery.sizeOf(context).width < 700;
    final pagePadding = narrow ? AppSpacing.lg : AppSpacing.xl;
    final summary = ref.watch(cashSummaryProvider(shiftId));
    final pending = ref.watch(pendingAccountsProvider).valueOrNull ?? const [];
    final pendingSales =
        ref.watch(pendingSalesProvider).valueOrNull ?? const [];
    final payments =
        ref.watch(cashPaymentsProvider(shiftId)).valueOrNull ?? const [];
    final movements =
        ref.watch(cashMovementsProvider(shiftId)).valueOrNull ?? const [];

    return summary.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudo cargar la caja',
        message: error.toString(),
        icon: Icons.point_of_sale_outlined,
      ),
      data: (data) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(pagePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppPageHeader(
                title: 'Caja',
                subtitle:
                    'Turno #${data.turno.id} abierto · ${data.turno.responsableNombre ?? 'Sin responsable'}',
                trailing: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(
                      label: 'Ingreso',
                      icon: Icons.add,
                      variant: AppButtonVariant.secondary,
                      onPressed: () =>
                          _movement(context, ref, TipoMovimientoCaja.ingreso),
                    ),
                    AppButton(
                      label: 'Retiro',
                      icon: Icons.remove,
                      variant: AppButtonVariant.secondary,
                      onPressed: () =>
                          _movement(context, ref, TipoMovimientoCaja.retiro),
                    ),
                    AppButton(
                      label: 'Gasto',
                      icon: Icons.receipt_long_outlined,
                      variant: AppButtonVariant.secondary,
                      onPressed: () =>
                          _movement(context, ref, TipoMovimientoCaja.gasto),
                    ),
                    AppButton(
                      label: 'Cerrar turno',
                      icon: Icons.lock_outline,
                      onPressed: () => _close(context, ref, data),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _Metrics(summary: data),
              const SizedBox(height: AppSpacing.xl),
              _Section(
                title: 'Cuentas pendientes',
                child: pending.isEmpty
                    ? const _InlineEmpty(
                        message: 'No hay cuentas de mesa por cobrar.',
                      )
                    : Column(
                        children: [
                          for (final cuenta in pending)
                            _PendingAccountRow(
                              cuenta: cuenta,
                              onPay: () => _pay(context, ref, cuenta),
                            ),
                        ],
                      ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _Section(
                title: 'Ventas pendientes',
                child: pendingSales.isEmpty
                    ? const _InlineEmpty(
                        message: 'No hay ventas de mostrador por cobrar.',
                      )
                    : Column(
                        children: [
                          for (final sale in pendingSales)
                            _PendingSaleRow(
                              sale: sale,
                              onPay: () => _paySale(context, ref, sale),
                            ),
                        ],
                      ),
              ),
              const SizedBox(height: AppSpacing.xl),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 980;
                  final paymentsSection = _PaymentsSection(payments: payments);
                  final movementsSection = _MovementsSection(
                    movements: movements,
                  );
                  if (!wide) {
                    return Column(
                      children: [
                        paymentsSection,
                        const SizedBox(height: AppSpacing.xl),
                        movementsSection,
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: paymentsSection),
                      const SizedBox(width: AppSpacing.xl),
                      Expanded(child: movementsSection),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _movement(
    BuildContext context,
    WidgetRef ref,
    TipoMovimientoCaja type,
  ) async {
    final movement = await MovementDialog.show(context, tipo: type);
    if (movement == null) return;
    _refresh(ref);
  }

  Future<void> _pay(
    BuildContext context,
    WidgetRef ref,
    CuentaPendiente cuenta,
  ) async {
    final payment = await PaymentDialog.show(
      context,
      cuentaId: cuenta.cuentaId,
      ventaId: null,
      totalCents: cuenta.total,
      paidCents: cuenta.pagado,
      subjectLabel: 'Cuenta #${cuenta.cuentaId} · ${cuenta.mesaNombre}',
    );
    if (payment == null) return;
    _refresh(ref);
  }

  Future<void> _paySale(
    BuildContext context,
    WidgetRef ref,
    VentaPendiente sale,
  ) async {
    final payment = await PaymentDialog.show(
      context,
      cuentaId: null,
      ventaId: sale.ventaId,
      totalCents: sale.total,
      paidCents: sale.pagado,
      subjectLabel: 'Venta #${sale.ventaId} · Mostrador',
    );
    if (payment == null) return;
    _refresh(ref);
  }

  Future<void> _close(
    BuildContext context,
    WidgetRef ref,
    ResumenCaja summary,
  ) async {
    final close = await CloseShiftDialog.show(context, summary: summary);
    if (close == null) return;
    _refresh(ref);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Turno cerrado. Diferencia: ${Money(close.diferencia).formatted}',
        ),
        backgroundColor: close.diferencia == 0
            ? AppColors.felt800
            : AppColors.red,
      ),
    );
  }

  void _refresh(WidgetRef ref) {
    ref.invalidate(pendingAccountsProvider);
    ref.invalidate(pendingSalesProvider);
    ref.invalidate(recentSalesProvider);
    ref.invalidate(cashSummaryProvider);
    ref.invalidate(cashPaymentsProvider);
    ref.invalidate(cashMovementsProvider);
    ref.invalidate(currentShiftProvider);
  }
}

class _Metrics extends StatelessWidget {
  const _Metrics({required this.summary});

  final ResumenCaja summary;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 980
            ? 4
            : constraints.maxWidth >= 620
            ? 2
            : 1;
        final metrics = [
          _Metric(
            label: 'Fondo de apertura',
            value: Money(summary.turno.montoApertura).formatted,
          ),
          _Metric(
            label: 'Efectivo esperado',
            value: Money(summary.efectivoEsperado).formatted,
            accent: AppColors.brass,
          ),
          _Metric(
            label: 'Tiempo cobrado',
            value: Money(summary.tiempoCobrado).formatted,
          ),
          _Metric(
            label: 'Productos cobrados',
            value: Money(summary.productosCobrados).formatted,
          ),
        ];
        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppSpacing.md,
          crossAxisSpacing: AppSpacing.md,
          childAspectRatio: 2.8,
          children: metrics,
        );
      },
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, this.accent});

  final String label;
  final String value;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label.toUpperCase(),
            style: AppTypography.textTheme.labelSmall?.copyWith(
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: AppTypography.textTheme.headlineMedium?.copyWith(
              color: accent ?? AppColors.ink,
              fontFamily: AppTypography.fontMono,
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: AppTypography.textTheme.labelSmall?.copyWith(
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(padding: const EdgeInsets.all(AppSpacing.lg), child: child),
      ],
    );
  }
}

class _PendingAccountRow extends StatelessWidget {
  const _PendingAccountRow({required this.cuenta, required this.onPay});

  final CuentaPendiente cuenta;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.brassSoft,
              borderRadius: AppRadius.xsAll,
            ),
            child: const Icon(
              Icons.table_restaurant_outlined,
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
                  cuenta.mesaNombre,
                  style: AppTypography.textTheme.bodyMedium?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Cuenta #${cuenta.cuentaId} · Pagado ${Money(cuenta.pagado).formatted}',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            Money(cuenta.saldo).formatted,
            style: AppTypography.textTheme.titleMedium?.copyWith(
              color: AppColors.ink,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppButton(
            label: 'Cobrar',
            variant: AppButtonVariant.secondary,
            onPressed: onPay,
          ),
        ],
      ),
    );
  }
}

class _PendingSaleRow extends StatelessWidget {
  const _PendingSaleRow({required this.sale, required this.onPay});

  final VentaPendiente sale;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.brassSoft,
              borderRadius: AppRadius.xsAll,
            ),
            child: const Icon(
              Icons.storefront_outlined,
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
                  'Venta #${sale.ventaId}',
                  style: AppTypography.textTheme.bodyMedium?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Pagado ${Money(sale.pagado).formatted}',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            Money(sale.saldo).formatted,
            style: AppTypography.textTheme.titleMedium?.copyWith(
              color: AppColors.ink,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppButton(
            label: 'Cobrar',
            variant: AppButtonVariant.secondary,
            onPressed: onPay,
          ),
        ],
      ),
    );
  }
}

class _PaymentsSection extends StatelessWidget {
  const _PaymentsSection({required this.payments});

  final List<Pago> payments;

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Pagos del turno',
      child: payments.isEmpty
          ? const _InlineEmpty(message: 'Todavía no hay pagos.')
          : Column(
              children: [
                for (final payment in payments) _PaymentRow(payment: payment),
              ],
            ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.payment});

  final Pago payment;

  @override
  Widget build(BuildContext context) {
    final origin = payment.cuentaId != null
        ? 'Cuenta #${payment.cuentaId}'
        : 'Venta #${payment.ventaId}';
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: payment.metodo == MetodoPago.efectivo
                  ? AppColors.green
                  : AppColors.slate,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              '$origin · ${payment.metodo.label}',
              style: AppTypography.textTheme.bodySmall?.copyWith(
                color: AppColors.inkSoft,
              ),
            ),
          ),
          Text(
            Money(payment.monto).formatted,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _MovementsSection extends StatelessWidget {
  const _MovementsSection({required this.movements});

  final List<MovimientoCaja> movements;

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Movimientos de caja',
      child: movements.isEmpty
          ? const _InlineEmpty(message: 'Sin ingresos, retiros ni gastos.')
          : Column(
              children: [
                for (final movement in movements)
                  _MovementRow(movement: movement),
              ],
            ),
    );
  }
}

class _MovementRow extends StatelessWidget {
  const _MovementRow({required this.movement});

  final MovimientoCaja movement;

  @override
  Widget build(BuildContext context) {
    final negative = movement.efectivoDelta < 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movement.tipo.label,
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.inkSoft,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  movement.motivo,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${negative ? '−' : '+'}${Money(movement.monto).formatted}',
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: negative ? AppColors.red : AppColors.green,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineEmpty extends StatelessWidget {
  const _InlineEmpty({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Text(
        message,
        style: AppTypography.textTheme.bodySmall?.copyWith(
          color: AppColors.muted,
        ),
      ),
    );
  }
}
