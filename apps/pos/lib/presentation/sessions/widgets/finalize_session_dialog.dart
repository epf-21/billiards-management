import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/cash/entities/cuenta.dart';
import 'package:pos/domain/cash/entities/descuento_cuenta.dart';
import 'package:pos/domain/sessions/entities/sesion_detalle.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';
import 'package:pos/presentation/sessions/providers/session_providers.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class FinalizeSessionDialog {
  static Future<Cuenta?> show(
    BuildContext context, {
    required SesionDetalle detail,
    required SessionQuote quote,
    required int userId,
    VoidCallback? onSessionLost,
  }) {
    return showDialog<Cuenta>(
      context: context,
      builder: (_) => _FinalizeSessionDialog(
        detail: detail,
        quote: quote,
        userId: userId,
        onSessionLost: onSessionLost,
      ),
    );
  }
}

class _FinalizeSessionDialog extends ConsumerStatefulWidget {
  const _FinalizeSessionDialog({
    required this.detail,
    required this.quote,
    required this.userId,
    this.onSessionLost,
  });

  final SesionDetalle detail;
  final SessionQuote quote;
  final int userId;
  final VoidCallback? onSessionLost;

  @override
  ConsumerState<_FinalizeSessionDialog> createState() =>
      _FinalizeSessionDialogState();
}

class _FinalizeSessionDialogState
    extends ConsumerState<_FinalizeSessionDialog> {
  final _manual = TextEditingController();
  TipoDescuentoCuenta? _type;
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _manual.dispose();
    super.dispose();
  }

  int get _discountCents {
    return switch (_type) {
      TipoDescuentoCuenta.tarjetaHora => Pricing.cardDiscountCents(
        widget.quote,
      ),
      TipoDescuentoCuenta.entradaManual =>
        Money.tryParse(_manual.text)?.cents ?? 0,
      null => 0,
    };
  }

  int get _totalCents => widget.quote.timeCents - _discountCents;

  Future<void> _finish() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final account = await ref.read(finalizarSesionProvider)(
        sessionId: widget.detail.sesion.id,
        userId: widget.userId,
        discountType: _type,
        manualDiscountCents: _type == TipoDescuentoCuenta.entradaManual
            ? Money.tryParse(_manual.text)?.cents
            : null,
      );
      if (mounted) Navigator.of(context).pop(account);
    } catch (error) {
      if (error is NotFoundError) {
        widget.onSessionLost?.call();
        if (mounted) Navigator.of(context).pop();
        return;
      }
      if (mounted) {
        setState(() {
          _error = error is AppError ? error.message : 'No se pudo finalizar.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: 'Finalizar cuenta',
      saveLabel: 'Finalizar cuenta',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _finish,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _summaryLine(
            'Tiempo · ${widget.quote.minutes} min',
            Money(widget.quote.timeCents).formatted,
          ),
          _summaryLine('Descuento', '− ${Money(_discountCents).formatted}'),
          const Divider(color: AppColors.lineStrong),
          _summaryLine(
            'Total de la cuenta',
            Money(_totalCents).formatted,
            strong: true,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'DESCUENTO DE CUENTA',
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
              fontWeight: FontWeight.w600,
              letterSpacing: .4,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: _DiscountButton(
                  label: 'Sin descuento',
                  selected: _type == null,
                  onTap: () => setState(() => _type = null),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _DiscountButton(
                  label: 'Tarjeta · 1 h',
                  selected: _type == TipoDescuentoCuenta.tarjetaHora,
                  onTap: () =>
                      setState(() => _type = TipoDescuentoCuenta.tarjetaHora),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _DiscountButton(
                  label: 'Manual',
                  selected: _type == TipoDescuentoCuenta.entradaManual,
                  onTap: () =>
                      setState(() => _type = TipoDescuentoCuenta.entradaManual),
                ),
              ),
            ],
          ),
          if (_type == TipoDescuentoCuenta.entradaManual) ...[
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _manual,
              label: 'Monto a descontar',
              hint: '0.00',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ],
          if (_type == TipoDescuentoCuenta.tarjetaHora) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              '1 hora a ${Money(widget.quote.currentRateCents).formatted}/h',
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.muted,
              ),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              _error!,
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.red,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _summaryLine(String label, String value, {bool strong = false}) {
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
            value,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              fontFamily: AppTypography.fontMono,
              color: AppColors.ink,
              fontWeight: strong ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _DiscountButton extends StatelessWidget {
  const _DiscountButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.brassSoft : AppColors.surface,
          border: Border.all(
            color: selected ? AppColors.brass : AppColors.line,
          ),
          borderRadius: AppRadius.xsAll,
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppTypography.textTheme.bodySmall?.copyWith(
            color: selected ? AppColors.ink : AppColors.inkSoft,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
