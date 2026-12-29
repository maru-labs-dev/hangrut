import 'package:hangrut/auth/domain/model/token_pair.dart';

abstract interface class AuthRepository {
  Future<TokenPair> login({
    required String username,
    required String password
  });

  Future<void> logout();
  Future<TokenPair?> read();
  Future<String> saveAccessToken(String refreshToken);
}