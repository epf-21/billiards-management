import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/presentation/auth/pages/auth_gate.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';

class AppStartup extends ConsumerWidget {
  const AppStartup({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bootstrap = ref.watch(appBootstrapProvider);
    return bootstrap.when(
      data: (_) => const AuthGate(),
      loading: () => const _StartupSplash(),
      error: (error, stackTrace) => _StartupError(message: error.toString()),
    );
  }
}

class _StartupSplash extends StatelessWidget {
  const _StartupSplash();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.felt900,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _BrandMark(),
            SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: 96,
              child: LinearProgressIndicator(
                minHeight: 2,
                color: AppColors.brass,
                backgroundColor: AppColors.lineStrong,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StartupError extends StatelessWidget {
  const _StartupError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Text(
            'No se pudo abrir la base local.\n$message',
            textAlign: TextAlign.center,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.brass,
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
      child: Text(
        '8',
        style: AppTypography.textTheme.displayMedium?.copyWith(
          color: AppColors.felt950,
        ),
      ),
    );
  }
}
