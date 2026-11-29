import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/config/app_config.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';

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
      backgroundColor: AppColors.felt950,
      body: Stack(
        children: [
          const Positioned.fill(child: _LoginBackdrop()),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final mobile = constraints.maxWidth < 960;
                final padding = mobile ? AppSpacing.lg : AppSpacing.xxl;
                return SingleChildScrollView(
                  padding: EdgeInsets.all(padding),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - padding * 2,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: mobile ? 500 : 1050,
                        ),
                        child: mobile
                            ? _MobileLoginCard(
                                username: _username,
                                password: _password,
                                error: _error,
                                loading: _loading,
                                onSubmit: _submit,
                              )
                            : _DesktopLoginCard(
                                username: _username,
                                password: _password,
                                error: _error,
                                loading: _loading,
                                onSubmit: _submit,
                              ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopLoginCard extends StatelessWidget {
  const _DesktopLoginCard({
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
    return Container(
      decoration: const BoxDecoration(
        borderRadius: AppRadius.lgAll,
        boxShadow: [
          BoxShadow(
            color: Color(0x66000000),
            offset: Offset(0, 24),
            blurRadius: 60,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: AppRadius.lgAll,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(width: 365, child: _BrandAside()),
              Expanded(
                child: Container(
                  color: AppColors.paper,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xxl,
                    AppSpacing.xxl,
                    AppSpacing.xxl,
                    AppSpacing.xl,
                  ),
                  child: _LoginForm(
                    username: username,
                    password: password,
                    error: error,
                    loading: loading,
                    onSubmit: onSubmit,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileLoginCard extends StatelessWidget {
  const _MobileLoginCard({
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
    return Container(
      decoration: const BoxDecoration(
        borderRadius: AppRadius.lgAll,
        boxShadow: [
          BoxShadow(
            color: Color(0x66000000),
            offset: Offset(0, 20),
            blurRadius: 46,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: AppRadius.lgAll,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.felt900, AppColors.felt800],
                ),
              ),
              child: const _BrandMark(),
            ),
            Container(
              color: AppColors.paper,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.xl,
              ),
              child: _LoginForm(
                username: username,
                password: password,
                error: error,
                loading: loading,
                onSubmit: onSubmit,
                compact: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandAside extends StatelessWidget {
  const _BrandAside();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.felt950, AppColors.felt900, AppColors.felt800],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -52,
            bottom: -88,
            child: Text(
              '8',
              style: AppTypography.textTheme.displayLarge?.copyWith(
                fontFamily: AppTypography.fontMono,
                fontSize: 300,
                color: AppColors.parchment.withValues(alpha: .045),
              ),
            ),
          ),
          Positioned(
            left: 28,
            right: 28,
            bottom: 34,
            child: Container(
              height: 1,
              color: AppColors.parchment.withValues(alpha: .12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _BrandMark(),
                const Spacer(),
                Text(
                  'La mesa cobra.\nTú controlas.',
                  style: AppTypography.textTheme.displayLarge?.copyWith(
                    color: AppColors.parchment,
                    fontSize: 49,
                    height: .9,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.brass,
            borderRadius: AppRadius.mdAll,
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
        Text(
          AppConfig.businessName.toUpperCase(),
          style: AppTypography.textTheme.titleLarge?.copyWith(
            color: AppColors.parchment,
            fontFamily: AppTypography.fontDisplay,
            fontWeight: FontWeight.w700,
            letterSpacing: .5,
          ),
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
    this.compact = false,
  });

  final TextEditingController username;
  final TextEditingController password;
  final String? error;
  final bool loading;
  final VoidCallback onSubmit;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 36, height: 3, color: AppColors.brass),
          const SizedBox(height: AppSpacing.md),
          Text(
            'INICIAR SESIÓN',
            style: AppTypography.textTheme.displayMedium?.copyWith(
              color: AppColors.ink,
              fontSize: compact ? 30 : 38,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _LoginField(
            controller: username,
            label: 'Usuario',
            hint: 'usuario',
            icon: Icons.person_outline,
            autofocus: true,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.username],
          ),
          const SizedBox(height: AppSpacing.md),
          _LoginField(
            controller: password,
            label: 'Contraseña',
            hint: '••••••••',
            icon: Icons.lock_outline,
            obscure: true,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            onSubmitted: onSubmit,
          ),
          if (error != null) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: AppColors.redSoft,
                border: Border.all(color: AppColors.red.withValues(alpha: .35)),
                borderRadius: AppRadius.mdAll,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 18,
                    color: AppColors.red,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      error!,
                      style: AppTypography.textTheme.bodyMedium?.copyWith(
                        color: AppColors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: loading ? null : onSubmit,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.felt800,
                foregroundColor: AppColors.parchment,
                disabledBackgroundColor: AppColors.felt800.withValues(
                  alpha: .55,
                ),
                disabledForegroundColor: AppColors.parchment.withValues(
                  alpha: .72,
                ),
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.mdAll,
                ),
                textStyle: AppTypography.textTheme.titleMedium?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 160),
                child: loading
                    ? const Row(
                        key: ValueKey('loading'),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.parchment,
                            ),
                          ),
                          SizedBox(width: AppSpacing.sm),
                          Text('Ingresando...'),
                        ],
                      )
                    : const Row(
                        key: ValueKey('idle'),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Entrar'),
                          SizedBox(width: AppSpacing.sm),
                          Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginField extends StatefulWidget {
  const _LoginField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.autofocus = false,
    this.textInputAction,
    this.onSubmitted,
    this.autofillHints,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final bool obscure;
  final bool autofocus;
  final TextInputAction? textInputAction;
  final VoidCallback? onSubmitted;
  final Iterable<String>? autofillHints;

  @override
  State<_LoginField> createState() => _LoginFieldState();
}

class _LoginFieldState extends State<_LoginField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: _hidden,
      autofocus: widget.autofocus,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      autocorrect: false,
      enableSuggestions: false,
      onSubmitted: widget.onSubmitted == null
          ? null
          : (_) => widget.onSubmitted!(),
      style: AppTypography.textTheme.bodyLarge?.copyWith(
        color: AppColors.ink,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      cursorColor: AppColors.brass,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        labelStyle: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.muted,
          fontSize: 14,
        ),
        floatingLabelStyle: AppTypography.textTheme.labelLarge?.copyWith(
          color: AppColors.brass,
          fontSize: 12,
        ),
        prefixIcon: Icon(widget.icon, size: 20, color: AppColors.muted),
        suffixIcon: widget.obscure
            ? IconButton(
                tooltip: _hidden ? 'Mostrar contraseña' : 'Ocultar contraseña',
                onPressed: () => setState(() => _hidden = !_hidden),
                icon: Icon(
                  _hidden
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                  color: AppColors.muted,
                ),
              )
            : null,
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 19,
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.line),
          borderRadius: AppRadius.mdAll,
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.brass, width: 1.5),
          borderRadius: AppRadius.mdAll,
        ),
      ),
    );
  }
}

class _LoginBackdrop extends StatelessWidget {
  const _LoginBackdrop();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.felt950, AppColors.felt900, AppColors.felt800],
        ),
      ),
      child: CustomPaint(painter: _FeltPatternPainter()),
    );
  }
}

class _FeltPatternPainter extends CustomPainter {
  const _FeltPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = AppColors.parchment.withValues(alpha: .035)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final brass = Paint()
      ..color = AppColors.brass.withValues(alpha: .08)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(-size.width * .1, size.height * .18),
      Offset(size.width * 1.1, size.height * .82),
      line,
    );
    canvas.drawLine(
      Offset(-size.width * .1, size.height * .82),
      Offset(size.width * 1.1, size.height * .18),
      line,
    );
    canvas.drawCircle(
      Offset(size.width * .78, size.height * .62),
      size.width * .22,
      brass,
    );
    canvas.drawCircle(
      Offset(size.width * .78, size.height * .62),
      size.width * .14,
      line,
    );
    canvas.drawCircle(
      Offset(size.width * .16, size.height * .82),
      size.width * .07,
      brass,
    );
    canvas.drawCircle(
      Offset(size.width * .16, size.height * .82),
      3,
      Paint()..color = AppColors.brass.withValues(alpha: .18),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
