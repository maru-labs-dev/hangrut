import 'package:hangrut/order/data/api/order_api.dart';
import 'package:hangrut/order/data/dto/order_request_dto.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:hangrut/order/domain/model/order_request.dart';
import 'package:hangrut/order/domain/model/order_response.dart';

class OrderRemoteDataSource {
  final OrderApi api;

  OrderRemoteDataSource(this.api);

  Future<GetOrder> getOrder(String? after, int? count) async {
    final response = await api.getOrder(after, count ?? 20);
    return response.toDomain();
  }

  Future<OrderResponse> postOrder(OrderRequest request) async {
    final response = await api.postOrder(orderRequest: OrderRequestDto.fromDomain(request));
    return response.toDomain();
  }
}