import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/config/app_config.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/domain/sessions/entities/estado_sesion.dart';
import 'package:pos/domain/sessions/rules/pricing.dart';
import 'package:pos/presentation/auth/pages/users_page.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/auth/widgets/change_password_dialog.dart';
import 'package:pos/presentation/cash/pages/cash_page.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/catalog/pages/catalog_page.dart';
import 'package:pos/presentation/history/pages/history_page.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/sales/pages/counter_page.dart';
import 'package:pos/presentation/salon/pages/salon_page.dart';
import 'package:pos/presentation/sessions/providers/session_providers.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_page_header.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final Set<int> _autoPausing = {};
  int _selectedIndex = 0;
  Timer? _limitTimer;

  @override
  void initState() {
    super.initState();
    _limitTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _enforceFixedLimits(),
    );
  }

  @override
  void dispose() {
    _limitTimer?.cancel();
    super.dispose();
  }

  Future<void> _enforceFixedLimits() async {
    final sessions = ref.read(openSessionsProvider).valueOrNull;
    if (sessions == null) return;
    final now = ref.read(clockProvider).now();
    for (final detail in sessions) {
      final session = detail.sesion;
      if (session.estado != EstadoSesion.activa) continue;
      final limit = Pricing.limitSeconds(session);
      if (limit == null || Pricing.remainingSeconds(detail, now) > 0) continue;
      if (!_autoPausing.add(session.id)) continue;
      try {
        await ref.read(pausarSesionProvider)(session.id);
        ref.invalidate(openSessionsProvider);
        if (!mounted) return;
        SystemSound.play(SystemSoundType.alert);
        HapticFeedback.vibrate();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Mesa ${session.mesaId}: tiempo fijo cumplido. La mesa quedó en pausa.',
            ),
            backgroundColor: AppColors.brass,
            duration: const Duration(seconds: 6),
          ),
        );
      } catch (_) {
        // A concurrent manual pause can win the state transition.
      } finally {
        _autoPausing.remove(session.id);
      }
    }
  }

  void _logout() {
    ref.read(authControllerProvider.notifier).logout();
  }

  void _openChangePassword() {
    showDialog<void>(
      context: context,
      builder: (_) => const ChangePasswordDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider);
    if (user == null) return const SizedBox.shrink();

    final shiftOpen = ref.watch(currentShiftProvider).valueOrNull != null;
    final items = [
      const _ShellItem('Salón', Icons.grid_view_rounded, null),
      const _ShellItem('Mostrador', Icons.storefront_outlined, null),
      _ShellItem(
        'Caja',
        Icons.point_of_sale_outlined,
        shiftOpen ? 'Abierta' : 'Cerrada',
      ),
      const _ShellItem('Historial', Icons.history, null),
      const _ShellItem('Productos', Icons.inventory_2_outlined, null),
      const _ShellItem('Reportes', Icons.bar_chart_rounded, null),
      if (user.esAdministrador)
        const _ShellItem('Usuarios', Icons.people_outline, null),
    ];
    final selectedIndex = _selectedIndex >= items.length
        ? items.length - 1
        : _selectedIndex;

    return LayoutBuilder(
      builder: (context, constraints) {
        final mobile = constraints.maxWidth < 900;
        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: AppColors.paper,
          drawer: mobile
              ? Drawer(
                  width: 224,
                  backgroundColor: AppColors.railMid,
                  child: SafeArea(
                    child: _Sidebar(
                      items: items,
                      selectedIndex: selectedIndex,
                      compact: false,
                      onSelected: (index) {
                        setState(() => _selectedIndex = index);
                        _scaffoldKey.currentState?.closeDrawer();
                      },
                    ),
                  ),
                )
              : null,
          body: SafeArea(
            child: mobile
                ? Column(
                    children: [
                      _MobileTopBar(
                        user: user,
                        shiftOpen: shiftOpen,
                        onChangePassword: _openChangePassword,
                        onLogout: _logout,
                        onMenu: () => _scaffoldKey.currentState?.openDrawer(),
                      ),
                      Expanded(child: _pageFor(selectedIndex, user)),
                    ],
                  )
                : Row(
                    children: [
                      _Sidebar(
                        items: items,
                        selectedIndex: selectedIndex,
                        compact: false,
                        onSelected: (index) =>
                            setState(() => _selectedIndex = index),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            _TopBar(
                              user: user,
                              shiftOpen: shiftOpen,
                              onChangePassword: _openChangePassword,
                              onLogout: _logout,
                            ),
                            Expanded(child: _pageFor(selectedIndex, user)),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _pageFor(int index, Usuario user) {
    if (index == 6 && user.esAdministrador) return const UsersPage();
    return switch (index) {
      0 => const SalonPage(),
      1 => const CounterPage(),
      2 => const CashPage(),
      3 => const HistoryPage(),
      4 => CatalogPage(isAdmin: user.esAdministrador),
      _ => const _SectionPlaceholder(
        title: 'Reportes',
        icon: Icons.bar_chart_rounded,
        emptyTitle: 'Sin datos del día',
        emptyMessage: 'El resumen aparecerá cuando existan operaciones.',
      ),
    };
  }
}

class _ShellItem {
  const _ShellItem(this.label, this.icon, this.count);

  final String label;
  final IconData icon;
  final String? count;
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.items,
    required this.selectedIndex,
    required this.compact,
    required this.onSelected,
  });

  final List<_ShellItem> items;
  final int selectedIndex;
  final bool compact;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: compact ? 64 : 224,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.railTop, AppColors.railMid, AppColors.railBottom],
          stops: [0, .58, 1],
        ),
        border: Border(right: BorderSide(color: AppColors.lineStrong)),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? AppSpacing.sm : AppSpacing.lg,
              vertical: AppSpacing.lg,
            ),
            child: Row(
              mainAxisAlignment: compact
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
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
                if (!compact) ...[
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConfig.businessName.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.textTheme.titleLarge?.copyWith(
                            color: AppColors.parchment,
                            fontFamily: AppTypography.fontDisplay,
                            fontWeight: FontWeight.w700,
                            letterSpacing: .4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.lineStrong),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.md,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final selected = index == selectedIndex;
                final content = InkWell(
                  onTap: () => onSelected(index),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: compact ? AppSpacing.sm : AppSpacing.md,
                      vertical: AppSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.brass.withValues(alpha: .14)
                          : Colors.transparent,
                      borderRadius: AppRadius.xsAll,
                      border: Border.all(
                        color: selected
                            ? AppColors.brass.withValues(alpha: .55)
                            : Colors.transparent,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: compact
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.start,
                      children: [
                        Icon(
                          item.icon,
                          size: 18,
                          color: selected
                              ? AppColors.brassBright
                              : AppColors.parchment.withValues(alpha: .64),
                        ),
                        if (!compact) ...[
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.textTheme.bodyMedium
                                  ?.copyWith(
                                    color: selected
                                        ? AppColors.parchment
                                        : AppColors.parchment.withValues(
                                            alpha: .64,
                                          ),
                                    fontWeight: selected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                            ),
                          ),
                          if (item.count != null)
                            Text(
                              item.count!,
                              style: AppTypography.textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppColors.parchment.withValues(
                                      alpha: .66,
                                    ),
                                  ),
                            ),
                        ],
                      ],
                    ),
                  ),
                );
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: compact
                      ? Tooltip(message: item.label, child: content)
                      : content,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileTopBar extends StatelessWidget {
  const _MobileTopBar({
    required this.user,
    required this.shiftOpen,
    required this.onChangePassword,
    required this.onLogout,
    required this.onMenu,
  });

  final Usuario user;
  final bool shiftOpen;
  final VoidCallback onChangePassword;
  final VoidCallback onLogout;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.railTop, AppColors.railMid, AppColors.railBottom],
          stops: [0, .58, 1],
        ),
        border: Border(bottom: BorderSide(color: AppColors.lineStrong)),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Abrir menú',
            onPressed: onMenu,
            icon: const Icon(Icons.menu, color: AppColors.parchment, size: 22),
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              AppConfig.businessName.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.textTheme.titleMedium?.copyWith(
                color: AppColors.parchment,
                fontFamily: AppTypography.fontDisplay,
                fontWeight: FontWeight.w700,
                letterSpacing: .4,
              ),
            ),
          ),
          Tooltip(
            message: shiftOpen ? 'Caja abierta' : 'Caja cerrada',
            child: Icon(
              Icons.point_of_sale_outlined,
              size: 20,
              color: shiftOpen ? AppColors.green : AppColors.muted,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          _UserMenu(
            user: user,
            showDetails: false,
            onChangePassword: onChangePassword,
            onLogout: onLogout,
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.user,
    required this.shiftOpen,
    required this.onChangePassword,
    required this.onLogout,
  });

  final Usuario user;
  final bool shiftOpen;
  final VoidCallback onChangePassword;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 1180;
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.railTop, AppColors.railMid, AppColors.railBottom],
          stops: [0, .58, 1],
        ),
        border: Border(bottom: BorderSide(color: AppColors.lineStrong)),
      ),
      child: Row(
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
          const Spacer(),
          _CashChip(open: shiftOpen),
          const SizedBox(width: AppSpacing.lg),
          const _ClockLabel(),
          const SizedBox(width: AppSpacing.lg),
          _UserMenu(
            user: user,
            showDetails: !compact,
            onChangePassword: onChangePassword,
            onLogout: onLogout,
          ),
        ],
      ),
    );
  }
}

class _UserMenu extends StatelessWidget {
  const _UserMenu({
    required this.user,
    required this.showDetails,
    required this.onChangePassword,
    required this.onLogout,
  });

  final Usuario user;
  final bool showDetails;
  final VoidCallback onChangePassword;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: user.nombre,
      color: AppColors.paper,
      onSelected: (value) {
        if (value == 'password') onChangePassword();
        if (value == 'logout') onLogout();
      },
      itemBuilder: (context) => const [
        PopupMenuItem(value: 'password', child: Text('Cambiar contraseña')),
        PopupMenuItem(value: 'logout', child: Text('Cerrar sesión')),
      ],
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: showDetails ? AppSpacing.sm : 4,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: AppColors.parchment.withValues(alpha: .05),
          border: Border.all(color: AppColors.parchment.withValues(alpha: .18)),
          borderRadius: AppRadius.xsAll,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.brass,
                borderRadius: BorderRadius.all(Radius.circular(2)),
              ),
              child: Text(
                _initials(user.nombre),
                style: AppTypography.textTheme.labelSmall?.copyWith(
                  color: AppColors.felt950,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (showDetails) ...[
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    user.nombre,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.textTheme.bodySmall?.copyWith(
                      color: AppColors.parchment,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    user.rol.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.textTheme.labelSmall?.copyWith(
                      color: AppColors.parchment.withValues(alpha: .58),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.xs),
              Icon(
                Icons.expand_more,
                size: 17,
                color: AppColors.parchment.withValues(alpha: .58),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CashChip extends StatelessWidget {
  const _CashChip({required this.open});

  final bool open;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.parchment.withValues(alpha: .05),
        border: Border.all(color: AppColors.parchment.withValues(alpha: .18)),
        borderRadius: AppRadius.xsAll,
      ),
      child: Text(
        open ? 'CAJA ABIERTA' : 'CAJA CERRADA',
        style: AppTypography.textTheme.labelMedium?.copyWith(
          color: AppColors.parchment.withValues(alpha: .82),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ClockLabel extends StatefulWidget {
  const _ClockLabel();

  @override
  State<_ClockLabel> createState() => _ClockLabelState();
}

class _ClockLabelState extends State<_ClockLabel> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '${_now.hour.toString().padLeft(2, '0')}:${_now.minute.toString().padLeft(2, '0')}',
      style: AppTypography.textTheme.labelMedium?.copyWith(
        color: AppColors.parchment.withValues(alpha: .72),
        fontSize: 13,
      ),
    );
  }
}

String _initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
      .toUpperCase();
}

class _SectionPlaceholder extends StatelessWidget {
  const _SectionPlaceholder({
    required this.title,
    required this.icon,
    required this.emptyTitle,
    required this.emptyMessage,
  });

  final String title;
  final IconData icon;
  final String emptyTitle;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppPageHeader(title: title),
          const SizedBox(height: AppSpacing.xl),
          Expanded(
            child: AppEmptyState(
              title: emptyTitle,
              message: emptyMessage,
              icon: icon,
            ),
          ),
        ],
      ),
    );
  }
}
