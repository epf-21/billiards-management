import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/shared/widgets/app_dropdown_field.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class TableForm {
  static Future<bool?> show(BuildContext context, {Mesa? existing}) {
    return showDialog<bool>(
      context: context,
      builder: (_) => _TableFormDialog(existing: existing),
    );
  }
}

class _TableFormDialog extends ConsumerStatefulWidget {
  const _TableFormDialog({this.existing});

  final Mesa? existing;

  @override
  ConsumerState<_TableFormDialog> createState() => _TableFormDialogState();
}

class _TableFormDialogState extends ConsumerState<_TableFormDialog> {
  late final TextEditingController _name;
  int? _rateId;
  late EstadoMesa _status;
  late bool _active;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.nombre ?? '');
    _rateId = widget.existing?.tarifaId;
    _status = widget.existing?.estado ?? EstadoMesa.libre;
    _active = widget.existing?.activa ?? true;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_rateId == null) {
      setState(() => _error = 'Selecciona una tarifa.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final draft = MesaDraft(
        tarifaId: _rateId!,
        nombre: _name.text,
        estado: _status,
        activa: _active,
      );
      if (widget.existing == null) {
        await ref.read(createTableProvider)(draft);
      } else {
        await ref.read(updateTableProvider)(widget.existing!.id, draft);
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
    final rates = ref.watch(ratesProvider).valueOrNull ?? const [];
    return AppFormDialog(
      title: widget.existing == null ? 'Nueva mesa' : 'Editar mesa',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _save,
      child: Column(
        children: [
          AppTextField(
            controller: _name,
            label: 'Nombre',
            hint: 'Mesa 01',
            autofocus: true,
          ),
          const SizedBox(height: AppSpacing.md),
          if (rates.isEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Primero crea una tarifa.',
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.red,
                ),
              ),
            )
          else
            AppDropdownField<int>(
              label: 'Tarifa',
              value: _rateId,
              items: rates.map((rate) => rate.id).toList(),
              itemLabel: (id) {
                final rate = rates.firstWhere((rate) => rate.id == id);
                return '${rate.nombre} · ${(rate.precioHora / 100).toStringAsFixed(2)} Bs/h';
              },
              onChanged: (value) => setState(() => _rateId = value),
            ),
          const SizedBox(height: AppSpacing.md),
          AppDropdownField<EstadoMesa>(
            label: 'Estado',
            value: _status,
            items: EstadoMesa.values,
            itemLabel: (status) => status.label,
            onChanged: (value) {
              if (value != null) setState(() => _status = value);
            },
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
