import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/cash/entities/metodo_pago.dart';
import 'package:pos/domain/cash/entities/pago.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class PaymentDialog {
  static Future<Pago?> show(
    BuildContext context, {
    required int? cuentaId,
    required int? ventaId,
    required int totalCents,
    required int paidCents,
    required String subjectLabel,
  }) {
    return showDialog<Pago>(
      context: context,
      builder: (_) => _PaymentDialog(
        cuentaId: cuentaId,
        ventaId: ventaId,
        totalCents: totalCents,
        paidCents: paidCents,
        subjectLabel: subjectLabel,
      ),
    );
  }
}

class _PaymentDialog extends ConsumerStatefulWidget {
  const _PaymentDialog({
    required this.cuentaId,
    required this.ventaId,
    required this.totalCents,
    required this.paidCents,
    required this.subjectLabel,
  });

  final int? cuentaId;
  final int? ventaId;
  final int totalCents;
  final int paidCents;
  final String subjectLabel;

  @override
  ConsumerState<_PaymentDialog> createState() => _PaymentDialogState();
}

class _PaymentDialogState extends ConsumerState<_PaymentDialog> {
  late final TextEditingController _amount;
  final _reference = TextEditingController();
  MetodoPago _metodo = MetodoPago.efectivo;
  String? _error;
  bool _saving = false;

  int get _saldo => widget.totalCents - widget.paidCents;

  @override
  void initState() {
    super.initState();
    _amount = TextEditingController(text: _formatInput(_saldo));
  }

  String _formatInput(int cents) {
    final units = cents ~/ 100;
    final fraction = (cents % 100).toString().padLeft(2, '0');
    return '$units.$fraction';
  }

  @override
  void dispose() {
    _amount.dispose();
    _reference.dispose();
    super.dispose();
  }

  Future<void> _pay() async {
    final user = ref.read(authControllerProvider);
    if (user == null) return;
    final amount = Money.tryParse(_amount.text)?.cents ?? 0;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final payment = await ref.read(registrarPagoProvider)(
        userId: user.id,
        cuentaId: widget.cuentaId,
        ventaId: widget.ventaId,
        metodo: _metodo,
        amountCents: amount,
        referencia: _metodo == MetodoPago.efectivo
            ? null
            : _reference.text.trim(),
        at: ref.read(clockProvider).now(),
      );
      if (mounted) Navigator.of(context).pop(payment);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is AppError
              ? error.message
              : 'No se pudo registrar el pago.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: 'Registrar pago',
      saveLabel: 'Cobrar',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _pay,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.subjectLabel,
            style: AppTypography.textTheme.titleLarge?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _Line(label: 'Total', value: Money(widget.totalCents).formatted),
          _Line(label: 'Pagado', value: Money(widget.paidCents).formatted),
          _Line(label: 'Saldo', value: Money(_saldo).formatted, strong: true),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _amount,
            label: 'Monto a cobrar',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            errorText: _error,
            labelStyle: AppTypography.textTheme.bodyMedium?.copyWith(
              color: AppColors.muted,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'MÉTODO DE PAGO',
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
              fontWeight: FontWeight.w600,
              letterSpacing: .4,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final method in MetodoPago.values)
                ChoiceChip(
                  label: Text(method.label),
                  selected: _metodo == method,
                  onSelected: (_) => setState(() => _metodo = method),
                  selectedColor: AppColors.brassSoft,
                  labelStyle: AppTypography.textTheme.bodyMedium?.copyWith(
                    color: AppColors.inkSoft,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.smAll,
                  ),
                ),
            ],
          ),
          if (_metodo != MetodoPago.efectivo) ...[
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _reference,
              label: 'Referencia',
              hint: 'Comprobante QR o transferencia',
            ),
          ],
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value, this.strong = false});

  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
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
            style: AppTypography.textTheme.bodyLarge?.copyWith(
              color: AppColors.ink,
              fontWeight: strong ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
