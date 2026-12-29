import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/order/domain/model/order_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_response_dto.g.dart';

@JsonSerializable()
class OrderResponseDto {
  final String id;
  final List<OrderProductsResponseDto> products;
  final OrderRestaurantResponseDto restaurant;
  final int totalPrice;
  final String createdAt;

  const OrderResponseDto({
    required this.id,
    required this.products,
    required this.restaurant,
    required this.totalPrice,
    required this.createdAt,
  });

  factory OrderResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseDtoFromJson(json);

  OrderResponse toDomain() => OrderResponse(
      id: id,
      products: products.map(
          (item) => item.toDomain()
      ).toList(),
      restaurant: restaurant.toDomain(),
      totalPrice: totalPrice,
      createdAt: createdAt
  );
}

@JsonSerializable()
class OrderProductsResponseDto {
  final OrderProductResponseDto product;
  final int count;

  OrderProductsResponseDto({required this.product, required this.count});

  factory OrderProductsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrderProductsResponseDtoFromJson(json);

  OrderProducts toDomain() => OrderProducts(count: count, product: product.toDomain());
}

@JsonSerializable()
class OrderProductResponseDto {
  final String id;
  final String name;
  @JsonKey(fromJson: pathToUrl)
  final String imgUrl;
  final String detail;
  final int price;

  const OrderProductResponseDto({
    required this.id,
    required this.name,
    required this.imgUrl,
    required this.detail,
    required this.price,
  });

  factory OrderProductResponseDto.fromJson(Map<String, dynamic> json) => _$OrderProductResponseDtoFromJson(json);
  OrderProduct toDomain() => OrderProduct(name: name);
}

@JsonSerializable()
class OrderRestaurantResponseDto {
  final String id;
  final String name;
  @JsonKey(fromJson: pathToUrl)
  final String thumbUrl;
  final List<String> tags;
  final String priceRange;
  final double ratings;
  final int ratingsCount;
  final int deliveryTime;
  final int deliveryFee;

  const OrderRestaurantResponseDto({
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

  factory OrderRestaurantResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrderRestaurantResponseDtoFromJson(json);

  OrderRestaurant toDomain() => OrderRestaurant(name: name, deliveryFee: deliveryFee);
}
