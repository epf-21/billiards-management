import 'package:flutter/material.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';

class AppFilterChip extends StatelessWidget {
  const AppFilterChip({
    required this.label,
    required this.active,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.smAll,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: active ? AppColors.felt800 : AppColors.surface,
          border: Border.all(
            color: active ? AppColors.felt800 : AppColors.line,
          ),
          borderRadius: AppRadius.smAll,
        ),
        child: Text(
          label.toUpperCase(),
          style: AppTypography.textTheme.bodySmall?.copyWith(
            color: active ? AppColors.parchment : AppColors.inkSoft,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: .3,
          ),
        ),
      ),
    );
  }
}
