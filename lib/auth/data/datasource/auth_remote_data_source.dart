import 'dart:convert';

import 'package:hangrut/auth/data/api/auth_api.dart';
import 'package:hangrut/auth/domain/model/token_pair.dart';

class AuthRemoteDataSource {
  final AuthApi api;

  AuthRemoteDataSource(this.api);

  Future<TokenPair> login({
    required String username,
    required String password,
  }) async {
    final basic = 'Basic ${base64.encode(utf8.encode('$username:$password'))}';
    final tokens = await api.login(basicToken: basic);
    return tokens.toDomain();
  }

  Future<String> token({required String refreshToken}) async {
    final bearerToken = 'Bearer $refreshToken';

    final response = await api.token(bearerToken: bearerToken);
    return response.toDomain().accessToken;
  }
}
