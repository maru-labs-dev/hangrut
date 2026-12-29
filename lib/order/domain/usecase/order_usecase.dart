import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:hangrut/order/domain/model/order_request.dart';
import 'package:hangrut/order/domain/model/order_response.dart';
import 'package:hangrut/order/domain/repository/order_repository.dart';
import 'package:hangrut/order/domain/repository/payment_repository.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:uuid/uuid.dart';

class OrderUseCase {
  final OrderRepository orderRepository;
  final PaymentRepository channelRepository;

  OrderUseCase({required this.orderRepository, required this.channelRepository});

  Future<GetOrder> getOrder(String? after, int? count) => orderRepository.getOrder(after, count);

  Future<OrderResponse?> postOrder({required List<Basket> data, required int deliveryFee}) async {
    final orderId = const Uuid().v4();
    final request = OrderRequest(
        id: orderId,
        products: data.map(
            (item) => OrderProductsRequest(productId: item.product.id, count: item.count)
        ).toList(),
        totalPrice: totalPrice(data) + deliveryFee
    );

    final channelPayment = await channelRepository.channelPayment(
        orderId,
        data.length > 1 ? '${data.first.product.name} 외 ${data.length - 1}개' : data.first.product.name,
        totalPrice(data) + deliveryFee
    );

    final channelRequest = channelPayment['status'];
    switch(channelRequest) {
      case 'success': return orderRepository.postOrder(request);
      case 'fail': throw PaymentFailException(channelPayment['message'] ?? '결제 실패');
      case 'cancel': return null;
      default: return null;
    }
  }
}

class PaymentFailException implements Exception {
  final String message;
  PaymentFailException(this.message);
}