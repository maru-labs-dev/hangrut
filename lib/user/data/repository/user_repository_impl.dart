import 'package:hangrut/user/data/datasource/user_remote_data_source.dart';
import 'package:hangrut/user/domain/model/basket_request.dart';
import 'package:hangrut/user/domain/model/user_me.dart';
import 'package:hangrut/user/domain/repository/user_repository.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remote;
  
  UserRepositoryImpl(this.remote);
  
  @override
  Future<List<Basket>> getBasket() async {
    return await remote.getBasket();
  }

  @override
  Future<List<Basket>> patchBasket(BasketBody basket) async {
    return await remote.patchBasket(basket);
  }

  @override
  Future<UserMe> getUserMe() async {
    return await remote.getUserMe();
  }
}
