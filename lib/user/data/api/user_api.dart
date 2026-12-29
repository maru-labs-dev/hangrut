import 'package:dio/dio.dart';
import 'package:hangrut/user/data/dto/basket_model_dto.dart';
import 'package:hangrut/user/data/dto/basket_request_dto.dart';
import 'package:hangrut/user/data/dto/user_me_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'user_api.g.dart';

@RestApi()
abstract class UserApi {
  factory UserApi(Dio dio, {String baseUrl}) = _UserApi;

  @GET('/user/me')
  Future<UserMeDto> getMe();

  @GET('/user/me/basket')
  Future<List<BasketModelDto>> getBasket();

  @PATCH('/user/me/basket')
  Future<List<BasketModelDto>> patchBasket({
    @Body() required BasketBodyDto basket,
  });
}
