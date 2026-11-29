import 'package:flutter/material.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/estado_mesa.dart';
import 'package:pos/domain/catalog/entities/mesa.dart';
import 'package:pos/domain/catalog/entities/tarifa.dart';
import 'package:pos/presentation/shared/widgets/app_card.dart';

class ChangeTableDialog {
  static Future<int?> show(
    BuildContext context, {
    required Mesa current,
    required List<Mesa> tables,
    required Map<int, Tarifa?> rates,
  }) {
    final available = tables
        .where(
          (table) =>
              table.id != current.id &&
              table.activa &&
              table.estado == EstadoMesa.libre,
        )
        .toList(growable: false);
    return showDialog<int>(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: AppCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CAMBIAR MESA',
                    style: AppTypography.textTheme.headlineMedium?.copyWith(
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (available.isEmpty)
                    Text(
                      'No hay mesas libres.',
                      style: AppTypography.textTheme.bodyMedium?.copyWith(
                        color: AppColors.muted,
                      ),
                    )
                  else
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: available.map((table) {
                          final rate = rates[table.tarifaId];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(table.nombre),
                            subtitle: Text(
                              rate == null
                                  ? 'Sin tarifa'
                                  : '${Money(rate.precioHora).formatted}/h · ${rate.nombre}',
                            ),
                            trailing: const Icon(Icons.swap_horiz, size: 18),
                            onTap: () => Navigator.of(context).pop(table.id),
                          );
                        }).toList(growable: false),
                      ),
                    ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancelar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
