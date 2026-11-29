import 'package:pos/domain/auth/entities/usuario.dart';

class AuthUser {
  const AuthUser({required this.usuario, required this.hashAcceso});

  final Usuario usuario;
  final String hashAcceso;
}
