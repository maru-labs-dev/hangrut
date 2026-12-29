import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:hangrut/order/domain/model/order_request.dart';
import 'package:hangrut/order/domain/model/order_response.dart';

abstract interface class OrderRepository {
  Future<GetOrder> getOrder(String? after, int? count);
  Future<OrderResponse> postOrder(OrderRequest request);
}