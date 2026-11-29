import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/cash/entities/turno_caja.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class OpenShiftDialog {
  static Future<TurnoCaja?> show(BuildContext context) {
    return showDialog<TurnoCaja>(
      context: context,
      builder: (_) => const _OpenShiftDialog(),
    );
  }
}

class _OpenShiftDialog extends ConsumerStatefulWidget {
  const _OpenShiftDialog();

  @override
  ConsumerState<_OpenShiftDialog> createState() => _OpenShiftDialogState();
}

class _OpenShiftDialogState extends ConsumerState<_OpenShiftDialog> {
  final _amount = TextEditingController(text: '0.00');
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    final user = ref.read(authControllerProvider);
    if (user == null) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final shift = await ref.read(abrirTurnoProvider)(
        userId: user.id,
        responsableNombre: user.nombre,
        openingCents: Money.tryParse(_amount.text)?.cents ?? 0,
        at: ref.read(clockProvider).now(),
      );
      if (mounted) Navigator.of(context).pop(shift);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is AppError ? error.message : 'No se pudo abrir la caja.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: 'Abrir turno de caja',
      saveLabel: 'Abrir turno',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _open,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Registra el fondo inicial del cajón. Todo cobro de cuentas y ventas quedará en este turno.',
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _amount,
            label: 'Fondo de apertura',
            hint: '0.00',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            errorText: _error,
          ),
        ],
      ),
    );
  }
}
