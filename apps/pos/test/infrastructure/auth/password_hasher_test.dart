import 'package:flutter_test/flutter_test.dart';
import 'package:pos/infrastructure/auth/security/password_hasher_impl.dart';

void main() {
  const hasher = PasswordHasherImpl();

  test('hash stores salt and iterations and never the password', () async {
    final hash = await hasher.hash('admin123');

    expect(hash, startsWith(r'pbkdf2$120000$'));
    expect(hash, isNot(contains('admin123')));
    expect(hash.split(r'$'), hasLength(4));
  });

  test('verify accepts the right password and rejects another', () async {
    final hash = await hasher.hash('admin123');

    expect(await hasher.verify(password: 'admin123', storedHash: hash), isTrue);
    expect(await hasher.verify(password: 'otra', storedHash: hash), isFalse);
    expect(
      await hasher.verify(password: 'admin123', storedHash: 'bad'),
      isFalse,
    );
  });
}
