import 'package:dio/dio.dart';
import 'package:hangrut/restaurant/data/dto/restaurant_dto.dart';
import 'package:hangrut/restaurant/data/dto/restaurant_info_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'restaurant_api.g.dart';

@RestApi()
abstract class RestaurantApi {
  factory RestaurantApi(Dio dio, {String baseUrl}) = _RestaurantApi;

  @GET('/restaurant')
  Future<RestaurantDto> getRestaurant(
    @Query('after') String? after,
    @Query('count') int count,
  );

  @GET('/restaurant/{rid}')
  Future<RestaurantInfoDto> getRestaurantInfo({
    @Path() required String rid,
  });
}
