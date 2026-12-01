import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/auth/widgets/user_form.dart';
import 'package:pos/presentation/shared/widgets/app_button.dart';
import 'package:pos/presentation/shared/widgets/app_card.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_page_header.dart';
import 'package:pos/presentation/shared/widgets/app_status_badge.dart';

class UsersPage extends ConsumerWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actor = ref.watch(authControllerProvider);
    final users = ref.watch(listarUsuariosProvider);
    if (actor == null) return const SizedBox.shrink();
    final narrow = MediaQuery.sizeOf(context).width < 700;
    return Padding(
      padding: EdgeInsets.all(narrow ? AppSpacing.lg : AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppPageHeader(
            title: 'Usuarios',
            subtitle: 'Accesos locales del salón.',
            trailing: AppButton(
              label: 'Nuevo usuario',
              icon: Icons.person_add_alt_1_outlined,
              onPressed: () async {
                final saved = await UserForm.show(context, actor: actor);
                if (saved == true) ref.invalidate(listarUsuariosProvider);
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: users.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => AppEmptyState(
                title: 'No se pudieron cargar los usuarios',
                message: error.toString(),
                icon: Icons.people_outline,
              ),
              data: (items) => AppCard(
                padding: EdgeInsets.zero,
                child: ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  itemCount: items.length,
                  separatorBuilder: (_, _) =>
                      const Divider(height: 1, color: AppColors.line),
                  itemBuilder: (_, index) => _UserRow(
                    user: items[index],
                    onEdit: () async {
                      final saved = await UserForm.show(
                        context,
                        actor: actor,
                        existing: items[index],
                      );
                      if (saved == true) ref.invalidate(listarUsuariosProvider);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserRow extends StatelessWidget {
  const _UserRow({required this.user, required this.onEdit});

  final Usuario user;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.brass,
              borderRadius: BorderRadius.all(Radius.circular(2)),
            ),
            child: Text(
              user.nombre.substring(0, 1).toUpperCase(),
              style: AppTypography.textTheme.labelMedium?.copyWith(
                color: AppColors.felt950,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        user.nombre,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.textTheme.titleMedium?.copyWith(
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AppStatusBadge(
                      label: user.activo ? 'Activo' : 'Inactivo',
                      color: user.activo ? AppColors.green : AppColors.muted,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${user.usuario} · ${user.rol.label}',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Editar',
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined, size: 17),
            color: AppColors.inkSoft,
          ),
        ],
      ),
    );
  }
}
