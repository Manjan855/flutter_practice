import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  final FlutterSecureStorage _storage;
  TokenStorage(this._storage);

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  Future<void> save({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: _accessKey, value: accessToken);
    await _storage.write(key: _refreshKey, value: refreshToken);
  }

  Future<String?> get accessToken => _storage.read(key: _accessKey);
  Future<String?> get refreshToken => _storage.read(key: _refreshKey);

  Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}
  class TokenStorage {
    final FlutterSecureStorage _storage;
    TokenStorage(this._storage);
    static const accessToken = 'access_token';
    static const refreshToken = 'refresh_token';

    Future<void> save({
      required String accessToken,
      required String refreshToken,
    
    })async{
      await _storage.write(key:_accessKey, value: accessToken);
      await _storage.write(key: _refreshKey, value: refreshToken)
    }
    Future<String?> get accessToken => _storage.read(key:_accessKey);
    Future<String?> get refreshToken => _storage.read(key: _refreshKey);

    Future<void> clear()async{
      await _storage.delete(key: _accessKey);
      await _storage.delete(key: _refreshKey);
    }
  }