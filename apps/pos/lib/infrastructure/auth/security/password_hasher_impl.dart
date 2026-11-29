import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:pos/domain/auth/rules/password_hasher.dart';

class PasswordHasherImpl implements PasswordHasher {
  const PasswordHasherImpl();

  static const _iterations = 120000;
  static const _bits = 256;

  Pbkdf2 get _pbkdf2 => Pbkdf2.hmacSha256(iterations: _iterations, bits: _bits);

  @override
  Future<String> hash(String password) async {
    final salt = SecretKeyData.random(length: 16).bytes;
    final key = await _pbkdf2.deriveKeyFromPassword(
      password: password,
      nonce: salt,
    );
    final bytes = await key.extractBytes();
    return 'pbkdf2\$$_iterations\$${base64Encode(salt)}\$${base64Encode(bytes)}';
  }

  @override
  Future<bool> verify({
    required String password,
    required String storedHash,
  }) async {
    final parts = storedHash.split(r'$');
    if (parts.length != 4 || parts[0] != 'pbkdf2') return false;

    final iterations = int.tryParse(parts[1]);
    if (iterations == null || iterations <= 0) return false;

    try {
      final salt = base64Decode(parts[2]);
      final expected = base64Decode(parts[3]);
      final pbkdf2 = Pbkdf2.hmacSha256(
        iterations: iterations,
        bits: expected.length * 8,
      );
      final key = await pbkdf2.deriveKeyFromPassword(
        password: password,
        nonce: salt,
      );
      final actual = await key.extractBytes();
      return _constantTimeEquals(actual, expected);
    } on FormatException {
      return false;
    }
  }
}

bool _constantTimeEquals(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var diff = 0;
  for (var i = 0; i < a.length; i++) {
    diff |= a[i] ^ b[i];
  }
  return diff == 0;
}
