import 'package:dio/dio.dart';
import 'package:hangrut/order/data/dto/get_order_response_dto.dart';
import 'package:hangrut/order/data/dto/order_request_dto.dart';
import 'package:hangrut/order/data/dto/order_response_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'order_api.g.dart';

@RestApi()
abstract class OrderApi {
  factory OrderApi(Dio dio, {String baseUrl}) = _OrderApi;

  @GET('/order')
  Future<GetOrderResponseDto> getOrder(
    @Query('after') String? after,
    @Query('count') int count,
  );

  @POST('/order')
  Future<OrderResponseDto> postOrder({
    @Body() required OrderRequestDto orderRequest,
  });
}
