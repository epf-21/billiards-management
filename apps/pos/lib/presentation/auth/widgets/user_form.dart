import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/auth/entities/rol_usuario.dart';
import 'package:pos/domain/auth/entities/usuario.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/shared/widgets/app_dropdown_field.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class UserForm {
  static Future<bool?> show(
    BuildContext context, {
    required Usuario actor,
    Usuario? existing,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => _UserFormDialog(actor: actor, existing: existing),
    );
  }
}

class _UserFormDialog extends ConsumerStatefulWidget {
  const _UserFormDialog({required this.actor, this.existing});

  final Usuario actor;
  final Usuario? existing;

  @override
  ConsumerState<_UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends ConsumerState<_UserFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _username;
  late final TextEditingController _password;
  late RolUsuario _role;
  late bool _active;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.nombre ?? '');
    _username = TextEditingController(text: widget.existing?.usuario ?? '');
    _password = TextEditingController();
    _role = widget.existing?.rol ?? RolUsuario.cajero;
    _active = widget.existing?.activo ?? true;
  }

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      if (widget.existing == null) {
        await ref.read(crearUsuarioProvider)(
          actor: widget.actor,
          nombre: _name.text,
          usuario: _username.text,
          rol: _role,
          password: _password.text,
        );
      } else {
        await ref.read(actualizarUsuarioProvider)(
          actor: widget.actor,
          id: widget.existing!.id,
          nombre: _name.text,
          usuario: _username.text,
          rol: _role,
          activo: _active,
        );
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is AppError ? error.message : 'No se pudo guardar.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppFormDialog(
      title: widget.existing == null ? 'Nuevo usuario' : 'Editar usuario',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _save,
      child: Column(
        children: [
          AppTextField(
            controller: _name,
            label: 'Nombre',
            hint: 'María Quispe',
            autofocus: true,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _username,
            label: 'Usuario',
            hint: 'maria.quispe',
          ),
          const SizedBox(height: AppSpacing.md),
          AppDropdownField<RolUsuario>(
            label: 'Rol',
            value: _role,
            items: RolUsuario.values,
            itemLabel: (role) => role.label,
            onChanged: (value) {
              if (value != null) setState(() => _role = value);
            },
          ),
          if (widget.existing == null) ...[
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _password,
              label: 'Contraseña',
              obscure: true,
            ),
          ] else ...[
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                'Activo',
                style: AppTypography.textTheme.bodyMedium?.copyWith(
                  color: AppColors.ink,
                ),
              ),
              value: _active,
              activeThumbColor: AppColors.brass,
              onChanged: (value) => setState(() => _active = value),
            ),
          ],
          if (_error != null)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                _error!,
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.red,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
