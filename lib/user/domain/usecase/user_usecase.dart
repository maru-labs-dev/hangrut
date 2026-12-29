import 'package:hangrut/user/domain/model/user_me.dart';
import 'package:hangrut/user/domain/repository/user_repository.dart';

class UserUseCase {
  final UserRepository repository;
  const UserUseCase(this.repository);

  Future<UserMe> getUserMe() => repository.getUserMe();
}