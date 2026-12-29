class Basket {
  final BasketProduct product;
  final int count;

  Basket({required this.product, required this.count});
}

class BasketProduct {
  final String id;
  final BasketRestaurant restaurant;
  final String name;
  final String imgUrl;
  final String detail;
  final int price;

  BasketProduct({
    required this.id,
    required this.restaurant,
    required this.name,
    required this.imgUrl,
    required this.detail,
    required this.price,
  });
}

class BasketRestaurant {
  final int deliveryFee;

  BasketRestaurant({required this.deliveryFee});
}