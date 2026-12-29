class OrderResponse {
  final String id;
  final List<OrderProducts> products;
  final OrderRestaurant restaurant;
  final int totalPrice;
  final String createdAt;

  const OrderResponse({
    required this.id,
    required this.products,
    required this.restaurant,
    required this.totalPrice,
    required this.createdAt,
  });
}

class OrderProducts {
  final int count;
  final OrderProduct product;
  const OrderProducts({required this.count, required this.product});
}

class OrderProduct {
  final String name;
  const OrderProduct({required this.name});
}

class OrderRestaurant {
  final String name;
  final int deliveryFee;

  const OrderRestaurant({
    required this.name,
    required this.deliveryFee
  });
}