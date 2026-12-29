import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:hangrut/user/domain/model/basket_request.dart';
import 'package:hangrut/user/domain/model/user_me.dart';

abstract interface class UserRepository {
  Future<UserMe> getUserMe();
  Future<List<Basket>> getBasket();
  Future<List<Basket>> patchBasket(BasketBody basket);
}