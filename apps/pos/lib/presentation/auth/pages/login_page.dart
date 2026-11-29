import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/config/app_config.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/shared/widgets/app_button.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  String? _error;
  bool _loading = false;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .login(username: _username.text, password: _password.text);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error is AppError
            ? error.message
            : 'No se pudo iniciar sesión.';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final showBrand = constraints.maxWidth >= 900;
          return Row(
            children: [
              if (showBrand) const Expanded(child: _LoginBrand()),
              Expanded(
                child: Container(
                  color: AppColors.paper,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 380),
                    child: _LoginForm(
                      username: _username,
                      password: _password,
                      error: _error,
                      loading: _loading,
                      onSubmit: _submit,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LoginBrand extends StatelessWidget {
  const _LoginBrand();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.felt900,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            bottom: -100,
            child: Text(
              '8',
              style: AppTypography.textTheme.displayLarge?.copyWith(
                fontFamily: AppTypography.fontMono,
                fontSize: 360,
                color: AppColors.parchment.withValues(alpha: .04),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _LoginBrandMark(),
              const Spacer(),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Text(
                  'La mesa cobra.\nTú controlas.',
                  style: AppTypography.textTheme.displayLarge?.copyWith(
                    color: AppColors.parchment,
                    fontSize: 68,
                    height: .88,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 390),
                child: Text(
                  'Mesas, tiempo, productos y caja en una sola instalación. Sin internet, sin servidores y sin depender de nadie.',
                  style: AppTypography.textTheme.bodyMedium?.copyWith(
                    color: AppColors.parchment.withValues(alpha: .62),
                    height: 1.6,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Operación local · SQLite · Sin conexión',
                style: AppTypography.textTheme.labelSmall?.copyWith(
                  color: AppColors.parchment.withValues(alpha: .35),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoginBrandMark extends StatelessWidget {
  const _LoginBrandMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.brass,
            borderRadius: BorderRadius.all(Radius.circular(2)),
          ),
          child: Text(
            '8',
            style: AppTypography.textTheme.headlineMedium?.copyWith(
              color: AppColors.felt950,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConfig.businessName.toUpperCase(),
              style: AppTypography.textTheme.titleLarge?.copyWith(
                color: AppColors.parchment,
                fontFamily: AppTypography.fontDisplay,
                fontWeight: FontWeight.w700,
                letterSpacing: .4,
              ),
            ),
            Text(
              'BILLIARDS POS',
              style: AppTypography.textTheme.labelSmall?.copyWith(
                color: AppColors.parchment.withValues(alpha: .58),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({
    required this.username,
    required this.password,
    required this.error,
    required this.loading,
    required this.onSubmit,
  });

  final TextEditingController username;
  final TextEditingController password;
  final String? error;
  final bool loading;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'INICIAR SESIÓN',
          style: AppTypography.textTheme.displayMedium?.copyWith(
            color: AppColors.ink,
            fontSize: 38,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Accede con tu cuenta local para abrir el salón.',
          style: AppTypography.textTheme.bodyMedium?.copyWith(
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _LoginField(
          controller: username,
          label: 'Usuario local',
          hint: 'usuario',
          icon: Icons.person_outline,
          autofocus: true,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: AppSpacing.md),
        _LoginField(
          controller: password,
          label: 'Contraseña',
          hint: '••••••••',
          icon: Icons.lock_outline,
          obscure: true,
          textInputAction: TextInputAction.done,
          onSubmitted: onSubmit,
        ),
        if (error != null) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.redSoft,
              border: Border.all(color: AppColors.red.withValues(alpha: .35)),
              borderRadius: AppRadius.xsAll,
            ),
            child: Text(
              error!,
              style: AppTypography.textTheme.bodySmall?.copyWith(
                color: AppColors.red,
              ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          width: double.infinity,
          child: AppButton(
            label: loading ? 'Ingresando...' : 'Entrar al salón',
            onPressed: loading ? null : onSubmit,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Acceso local. La sesión se pierde al cerrar la aplicación.',
          style: AppTypography.textTheme.bodySmall?.copyWith(
            color: AppColors.muted,
          ),
        ),
      ],
    );
  }
}

class _LoginField extends StatelessWidget {
  const _LoginField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.autofocus = false,
    this.textInputAction,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final bool obscure;
  final bool autofocus;
  final TextInputAction? textInputAction;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      autofocus: autofocus,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted == null ? null : (_) => onSubmitted!(),
      style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.ink),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 18, color: AppColors.muted),
        labelStyle: AppTypography.textTheme.bodySmall?.copyWith(
          color: AppColors.muted,
        ),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.line),
          borderRadius: AppRadius.xsAll,
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.brass),
          borderRadius: AppRadius.xsAll,
        ),
      ),
    );
  }
}
