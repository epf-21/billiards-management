import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/cash/entities/movimiento_caja.dart';
import 'package:pos/domain/cash/entities/tipo_movimiento_caja.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class MovementDialog {
  static Future<MovimientoCaja?> show(
    BuildContext context, {
    required TipoMovimientoCaja tipo,
  }) {
    return showDialog<MovimientoCaja>(
      context: context,
      builder: (_) => _MovementDialog(tipo: tipo),
    );
  }
}

class _MovementDialog extends ConsumerStatefulWidget {
  const _MovementDialog({required this.tipo});

  final TipoMovimientoCaja tipo;

  @override
  ConsumerState<_MovementDialog> createState() => _MovementDialogState();
}

class _MovementDialogState extends ConsumerState<_MovementDialog> {
  final _amount = TextEditingController();
  final _reason = TextEditingController();
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final user = ref.read(authControllerProvider);
    if (user == null) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final movement = await ref.read(registrarMovimientoProvider)(
        userId: user.id,
        tipo: widget.tipo,
        amountCents: Money.tryParse(_amount.text)?.cents ?? 0,
        motivo: _reason.text.trim(),
        at: ref.read(clockProvider).now(),
      );
      if (mounted) Navigator.of(context).pop(movement);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is AppError ? error.message : 'No se pudo registrar el movimiento.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: 'Registrar ${widget.tipo.label.toLowerCase()}',
      saveLabel: 'Registrar',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _save,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextField(
            controller: _amount,
            label: 'Monto',
            hint: '0.00',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            errorText: _error,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _reason,
            label: 'Motivo',
            hint: widget.tipo == TipoMovimientoCaja.gasto
                ? 'Compra de insumos'
                : 'Detalle del movimiento',
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            widget.tipo == TipoMovimientoCaja.ingreso
                ? 'El ingreso aumenta el efectivo esperado.'
                : 'El movimiento reduce el efectivo esperado.',
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
