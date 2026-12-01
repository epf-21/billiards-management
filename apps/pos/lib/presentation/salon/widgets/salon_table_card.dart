import 'package:flutter/material.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/presentation/salon/models/salon_table_view_data.dart';

class SalonTableCard extends StatelessWidget {
  const SalonTableCard({
    required this.table,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final SalonTableViewData table;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final maintenance = table.status == SalonTableStatus.maintenance;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.smAll,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.smAll,
            border: Border.all(
              color: selected ? AppColors.brassBright : AppColors.wood,
              width: selected ? 6 : 5,
            ),
            boxShadow: selected
                ? const [
                    BoxShadow(
                      color: AppColors.brassSoft,
                      offset: Offset(0, 0),
                      blurRadius: 0,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(2)),
            child: Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: maintenance
                          ? const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.woodMaint,
                                AppColors.woodMaint2,
                              ],
                            )
                          : const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [AppColors.felt700, AppColors.felt900],
                            ),
                    ),
                  ),
                ),
                const Positioned(left: 7, top: 7, child: _Pocket()),
                const Positioned(right: 7, top: 7, child: _Pocket()),
                const Positioned(left: 7, bottom: 7, child: _Pocket()),
                const Positioned(right: 7, bottom: 7, child: _Pocket()),
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          table.name.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.textTheme.titleMedium?.copyWith(
                            color: AppColors.parchment.withValues(alpha: .9),
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: .7,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          table.primary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: table.status == SalonTableStatus.free
                              ? AppTypography.textTheme.headlineMedium
                                    ?.copyWith(
                                      color: AppColors.mintSoft,
                                      letterSpacing: 1,
                                    )
                              : maintenance
                              ? AppTypography.textTheme.bodySmall?.copyWith(
                                  color: AppColors.clay,
                                  fontWeight: FontWeight.w600,
                                )
                              : AppTypography.textTheme.headlineLarge?.copyWith(
                                  color: AppColors.parchment,
                                  fontFamily: AppTypography.fontMono,
                                  fontSize: 25,
                                  letterSpacing: -.8,
                                ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          table.secondary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.textTheme.bodySmall?.copyWith(
                            color: AppColors.parchment.withValues(alpha: .68),
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                table.total ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.textTheme.labelMedium
                                    ?.copyWith(
                                      color: AppColors.brassBright,
                                      fontSize: 12,
                                    ),
                              ),
                            ),
                            if (table.status == SalonTableStatus.busy)
                              Text(
                                'cuenta',
                                style: AppTypography.textTheme.labelSmall
                                    ?.copyWith(
                                      color: AppColors.parchment.withValues(
                                        alpha: .48,
                                      ),
                                    ),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.only(top: AppSpacing.sm),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: AppColors.parchment.withValues(
                                  alpha: .18,
                                ),
                              ),
                            ),
                          ),
                          child: Text(
                            _footText(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.textTheme.labelSmall?.copyWith(
                              color: AppColors.parchment.withValues(alpha: .58),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _footText() {
    return switch (table.status) {
      SalonTableStatus.free => 'Abrir mesa',
      SalonTableStatus.busy => 'Ver cuenta',
      SalonTableStatus.reserved =>
        '${table.reservationTime ?? ''} · ${table.reservationName ?? ''}',
      SalonTableStatus.maintenance => 'Mantenimiento',
    };
  }
}

class _Pocket extends StatelessWidget {
  const _Pocket();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: const BoxDecoration(
        color: AppColors.felt950,
        shape: BoxShape.circle,
      ),
    );
  }
}
