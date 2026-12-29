import 'package:hangrut/auth/data/datasource/auth_remote_data_source.dart';
import 'package:hangrut/auth/data/storage/token_storage.dart';
import 'package:hangrut/auth/domain/model/token_pair.dart';
import 'package:hangrut/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final TokenStorage storage;

  const AuthRepositoryImpl({required this.remote, required this.storage});

  @override
  Future<TokenPair> login({
    required String username,
    required String password,
  }) async {
    final response = await remote.login(username: username, password: password);
    await storage.save(response);
    return response;
  }

  @override
  Future<void> logout() => storage.clean();

  @override
  Future<TokenPair?> read() => storage.read();

  @override
  Future<String> saveAccessToken(String refreshToken) async {
    final getAccessToken = await remote.token(refreshToken: refreshToken);
    await storage.accessTokenSave(getAccessToken);

    return getAccessToken;
  }
}