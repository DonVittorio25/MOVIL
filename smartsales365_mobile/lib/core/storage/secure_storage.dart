import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final FlutterSecureStorage _storage;

  SecureStorage(this._storage);

  // 💾 GUARDAR TOKEN DE ACCESO
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: 'access_token', value: token);
  }

  // 💾 GUARDAR TOKEN DE REFRESCO
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: 'refresh_token', value: token);
  }

  // 📖 LEER TOKEN DE ACCESO
  Future<String?> getAccessToken() async {
    return await _storage.read(key: 'access_token');
  }

  // 📖 LEER TOKEN DE REFRESCO
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: 'refresh_token');
  }

  // 🗑️ ELIMINAR TOKENS (LOGOUT)
  Future<void> clearTokens() async {
    await _storage.delete(key: 'access_token');
    await _storage.delete(key: 'refresh_token');
  }

  // 🔍 VERIFICAR SI HAY SESIÓN ACTIVA
  Future<bool> hasValidSession() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }
}