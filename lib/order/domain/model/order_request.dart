import 'package:hangrut/common/utils/data.dart';

class OrderRequest {
  final String id;
  final List<OrderProductsRequest> products;
  final int totalPrice;
  final String createdAt;

  OrderRequest({
    required this.id,
    required this.products,
    required this.totalPrice,
    String? createdAt
  }): createdAt = createdAt ?? createDate();
}

class OrderProductsRequest {
  final String productId;
  final int count;

  OrderProductsRequest({
    required this.productId,
    required this.count
  });
}
