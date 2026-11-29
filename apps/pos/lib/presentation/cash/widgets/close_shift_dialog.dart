import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/cash/entities/cierre_caja.dart';
import 'package:pos/domain/cash/entities/resumen_caja.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class CloseShiftDialog {
  static Future<CierreCaja?> show(
    BuildContext context, {
    required ResumenCaja summary,
  }) {
    return showDialog<CierreCaja>(
      context: context,
      builder: (_) => _CloseShiftDialog(summary: summary),
    );
  }
}

class _CloseShiftDialog extends ConsumerStatefulWidget {
  const _CloseShiftDialog({required this.summary});

  final ResumenCaja summary;

  @override
  ConsumerState<_CloseShiftDialog> createState() => _CloseShiftDialogState();
}

class _CloseShiftDialogState extends ConsumerState<_CloseShiftDialog> {
  final _counted = TextEditingController();
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _counted.dispose();
    super.dispose();
  }

  int get _countedCents => Money.tryParse(_counted.text)?.cents ?? 0;

  int get _difference => _countedCents - widget.summary.efectivoEsperado;

  Future<void> _close() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final close = await ref.read(cerrarTurnoProvider)(
        shiftId: widget.summary.turno.id,
        countedCents: _countedCents,
        at: ref.read(clockProvider).now(),
      );
      if (mounted) Navigator.of(context).pop(close);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is AppError ? error.message : 'No se pudo cerrar la caja.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: 'Cerrar turno',
      saveLabel: 'Cerrar turno',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _close,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Line(
            label: 'Fondo de apertura',
            value: Money(widget.summary.turno.montoApertura).formatted,
          ),
          _Line(
            label: 'Efectivo esperado',
            value: Money(widget.summary.efectivoEsperado).formatted,
            strong: true,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _counted,
            label: 'Efectivo contado',
            hint: '0.00',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            errorText: _error,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: AppSpacing.md),
          _Line(
            label: 'Diferencia',
            value: Money(_difference).formatted,
            color: _difference == 0
                ? AppColors.green
                : _difference > 0
                ? AppColors.brass
                : AppColors.red,
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.label,
    required this.value,
    this.strong = false,
    this.color,
  });

  final String label;
  final String value;
  final bool strong;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.muted,
                fontWeight: strong ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          Text(
            value,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: color ?? AppColors.ink,
              fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
