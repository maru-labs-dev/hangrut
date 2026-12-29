class RestaurantInfo {
  final String id;
  final String name;
  final String thumbUrl;
  final List<String> tags;
  final String priceRange;
  final double ratings;
  final int ratingsCount;
  final int deliveryTime;
  final int deliveryFee;
  final String detail;
  final List<Product> product;

  RestaurantInfo({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.tags,
    required this.priceRange,
    required this.ratings,
    required this.ratingsCount,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.detail,
    required this.product,
  });
}

class Product {
  final String id;
  final String name;
  final String detail;
  final String imgUrl;
  final int price;

  Product({
    required this.id,
    required this.name,
    required this.detail,
    required this.imgUrl,
    required this.price,
  });
}