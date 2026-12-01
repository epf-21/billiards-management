import 'package:flutter/material.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class StartSessionChoice {
  const StartSessionChoice({required this.mode, this.minutes});

  final ModalidadSesion mode;
  final int? minutes;
}

class StartSessionDialog {
  static Future<StartSessionChoice?> show(
    BuildContext context, {
    required Mesa table,
    required Tarifa? rate,
  }) {
    return showDialog<StartSessionChoice>(
      context: context,
      builder: (_) => _StartSessionDialog(table: table, rate: rate),
    );
  }
}

class _StartSessionDialog extends StatefulWidget {
  const _StartSessionDialog({required this.table, required this.rate});

  final Mesa table;
  final Tarifa? rate;

  @override
  State<_StartSessionDialog> createState() => _StartSessionDialogState();
}

class _StartSessionDialogState extends State<_StartSessionDialog> {
  final _minutes = TextEditingController(text: '60');
  ModalidadSesion _mode = ModalidadSesion.libre;
  String? _error;

  @override
  void dispose() {
    _minutes.dispose();
    super.dispose();
  }

  void _submit() {
    if (_mode == ModalidadSesion.tiempoDefinido) {
      final minutes = int.tryParse(_minutes.text.trim());
      if (minutes == null || minutes <= 0) {
        setState(() => _error = 'Ingresa los minutos contratados.');
        return;
      }
      Navigator.of(
        context,
      ).pop(StartSessionChoice(mode: _mode, minutes: minutes));
      return;
    }
    Navigator.of(context).pop(StartSessionChoice(mode: _mode));
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: 'Abrir ${widget.table.nombre}',
      saveLabel: 'Abrir sesión',
      onCancel: () => Navigator.of(context).pop(),
      onSave: _submit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.rate == null
                ? 'Sin tarifa'
                : '${widget.rate!.nombre} · ${(widget.rate!.precioHora / 100).toStringAsFixed(2)} Bs/h',
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SegmentedButton<ModalidadSesion>(
            segments: const [
              ButtonSegment(
                value: ModalidadSesion.libre,
                label: Text('Tiempo libre'),
              ),
              ButtonSegment(
                value: ModalidadSesion.tiempoDefinido,
                label: Text('Tiempo fijo'),
              ),
            ],
            selected: {_mode},
            onSelectionChanged: (value) => setState(() {
              _mode = value.first;
              _error = null;
            }),
          ),
          if (_mode == ModalidadSesion.tiempoDefinido) ...[
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _minutes,
              label: 'Minutos contratados',
              hint: '60',
              keyboardType: TextInputType.number,
              autofocus: true,
              errorText: _error,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
              onSubmitted: _submit,
            ),
          ],
        ],
      ),
    );
  }
}
