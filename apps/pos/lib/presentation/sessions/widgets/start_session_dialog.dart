import 'package:flutter/material.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/domain/sessions/entities/modalidad_sesion.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';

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
  ModalidadSesion _mode = ModalidadSesion.libre;
  int _minutes = 60;

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: 'Abrir ${widget.table.nombre}',
      saveLabel: 'Abrir sesión',
      onCancel: () => Navigator.of(context).pop(),
      onSave: () {
        Navigator.of(context).pop(
          StartSessionChoice(
            mode: _mode,
            minutes: _mode == ModalidadSesion.tiempoDefinido ? _minutes : null,
          ),
        );
      },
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
            onSelectionChanged: (value) => setState(() => _mode = value.first),
          ),
          if (_mode == ModalidadSesion.tiempoDefinido) ...[
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<int>(
              initialValue: _minutes,
              decoration: const InputDecoration(
                labelText: 'Minutos contratados',
              ),
              items: const [30, 45, 60, 90, 120]
                  .map(
                    (minutes) => DropdownMenuItem(
                      value: minutes,
                      child: Text('$minutes minutos'),
                    ),
                  )
                  .toList(growable: false),
              onChanged: (value) {
                if (value != null) setState(() => _minutes = value);
              },
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Text(
            'La tarifa se cobra por minuto jugado. Las pausas no se cobran.',
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
