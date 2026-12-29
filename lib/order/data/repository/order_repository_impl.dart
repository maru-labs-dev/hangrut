import 'package:hangrut/order/data/datasource/order_remote_datasource.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:hangrut/order/domain/model/order_request.dart';
import 'package:hangrut/order/domain/model/order_response.dart';
import 'package:hangrut/order/domain/repository/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remote;

  OrderRepositoryImpl(this.remote);

  @override
  Future<GetOrder> getOrder(String? after, int? count) async =>
      await remote.getOrder(after, count);

  @override
  Future<OrderResponse> postOrder(OrderRequest request) async =>
      await remote.postOrder(request);
}
