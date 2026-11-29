abstract interface class PasswordHasher {
  Future<String> hash(String password);
  Future<bool> verify({required String password, required String storedHash});
}
