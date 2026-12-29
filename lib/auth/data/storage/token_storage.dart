import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hangrut/auth/domain/model/token_pair.dart';
import 'package:hangrut/common/utils/data.dart';

class TokenStorage {
  final FlutterSecureStorage storage;

  TokenStorage(this.storage);

  Future<void> save(TokenPair tokens) async {
    await storage.write(key: ACCESS_TOKEN, value: tokens.accessToken);
    await storage.write(key: REFRESH_TOKEN, value: tokens.refreshToken);
  }

  Future<void> accessTokenSave(String accessToken) async =>
    await storage.write(key: ACCESS_TOKEN, value: accessToken);


  Future<TokenPair?> read() async {
    final accessToken = await storage.read(key: ACCESS_TOKEN);
    final refreshToken = await storage.read(key: REFRESH_TOKEN);

    if (accessToken == null || refreshToken == null) return null;
    return TokenPair(accessToken: accessToken, refreshToken: refreshToken);
  }

  Future<void> clean() async {
    await storage.delete(key: ACCESS_TOKEN);
    await storage.delete(key: REFRESH_TOKEN);
  }
}