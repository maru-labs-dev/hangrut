import 'package:hangrut/user/data/api/user_api.dart';
import 'package:hangrut/user/data/dto/basket_request_dto.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:hangrut/user/domain/model/basket_request.dart';
import 'package:hangrut/user/domain/model/user_me.dart';

class UserRemoteDataSource {
  final UserApi api;
  UserRemoteDataSource(this.api);

  Future<UserMe> getUserMe() async {
    final response = await api.getMe();
    return response.toDomain();
  }

  Future<List<Basket>> getBasket() async {
    final response = await api.getBasket();
    return response.map((e) => e.toDomain()).toList();
  }

  Future<List<Basket>> patchBasket(BasketBody basket) async {
    final response = await api.patchBasket(basket: BasketBodyDto.fromDomain(basket));
    return response.map((e) => e.toDomain()).toList();
  }
}