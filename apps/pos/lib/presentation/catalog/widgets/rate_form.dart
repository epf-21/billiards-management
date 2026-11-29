import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class RateForm {
  static Future<bool?> show(BuildContext context, {Tarifa? existing}) {
    return showDialog<bool>(
      context: context,
      builder: (_) => _RateFormDialog(existing: existing),
    );
  }
}

class _RateFormDialog extends ConsumerStatefulWidget {
  const _RateFormDialog({this.existing});

  final Tarifa? existing;

  @override
  ConsumerState<_RateFormDialog> createState() => _RateFormDialogState();
}

class _RateFormDialogState extends ConsumerState<_RateFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _price;
  late bool _active;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.nombre ?? '');
    _price = TextEditingController(
      text: widget.existing == null
          ? ''
          : Money(
              widget.existing!.precioHora,
            ).formatted.replaceFirst('Bs ', ''),
    );
    _active = widget.existing?.activa ?? true;
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final price = Money.tryParse(_price.text);
    if (price == null) {
      setState(() => _error = 'Ingresa un precio válido.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final draft = TarifaDraft(
        nombre: _name.text,
        precioHora: price.cents,
        activa: _active,
      );
      if (widget.existing == null) {
        await ref.read(createRateProvider)(draft);
      } else {
        await ref.read(updateRateProvider)(widget.existing!.id, draft);
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is AppError ? error.message : 'No se pudo guardar.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: widget.existing == null ? 'Nueva tarifa' : 'Editar tarifa',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _save,
      child: Column(
        children: [
          AppTextField(
            controller: _name,
            label: 'Nombre',
            hint: 'Mesa estándar',
            autofocus: true,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _price,
            label: 'Precio por hora',
            hint: '15.00',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: AppSpacing.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Activa',
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.ink,
              ),
            ),
            value: _active,
            activeThumbColor: AppColors.brass,
            onChanged: (value) => setState(() => _active = value),
          ),
          if (_error != null)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                _error!,
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.red,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
