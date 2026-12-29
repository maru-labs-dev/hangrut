import 'package:hangrut/auth/domain/model/token_pair.dart';
import 'package:hangrut/auth/domain/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  const LoginUseCase(this.repository);

  Future<TokenPair> login({required String username, required String password}) => repository.login(username: username, password: password);

  Future<void> logout() => repository.logout();
  Future<TokenPair?> read() => repository.read();
}