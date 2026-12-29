class Restaurant {
  final RestaurantMeta meta;
  final List<RestaurantData> data;

  const Restaurant({required this.meta, required this.data});
}

class RestaurantMeta {
  final int count;
  final bool hasMore;

  const RestaurantMeta({required this.count, required this.hasMore});
}

class RestaurantData {
  final String id;
  final String name;
  final String thumbUrl;
  final List<String> tags;
  final String priceRange;
  final double ratings;
  final int ratingsCount;
  final int deliveryTime;
  final int deliveryFee;

  const RestaurantData({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.tags,
    required this.priceRange,
    required this.ratings,
    required this.ratingsCount,
    required this.deliveryTime,
    required this.deliveryFee,
  });
}
