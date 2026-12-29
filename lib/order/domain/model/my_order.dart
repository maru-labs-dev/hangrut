class GetOrder {
  final GetOrderMeta meta;
  final List<GetOrderData> data;

  const GetOrder({
    required this.meta,
    required this.data
  });
}

class GetOrderMeta {
  final int count;
  final bool hasMore;

  const GetOrderMeta({required this.count, required this.hasMore});
}

class GetOrderData {
  final String id;
  final GetOrderRestaurant restaurant;
  final List<GetOrderProducts> products;
  final int totalPrice;
  final String createdAt;
  
  const GetOrderData({
    required this.id,
    required this.restaurant,
    required this.products,
    required this.totalPrice,
    required this.createdAt,
  });
}

class GetOrderRestaurant {
  final String id;
  final String name;
  final int deliveryFee;
  
  const GetOrderRestaurant({
    required this.id,
    required this.name,
    required this.deliveryFee
  });
}

class GetOrderProducts {
  final GetOrderProduct product;
  final int count;

  const GetOrderProducts({
    required this.product,
    required this.count
  });
}

class GetOrderProduct {
  final String id;
  final String name;
  final String imgUrl;
  final int price;
  
  const GetOrderProduct({
    required this.id,
    required this.name,
    required this.imgUrl,
    required this.price
  });
}