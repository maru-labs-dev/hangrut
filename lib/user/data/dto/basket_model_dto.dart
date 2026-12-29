import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:json_annotation/json_annotation.dart';

part 'basket_model_dto.g.dart';

@JsonSerializable()
class BasketModelDto {
  final BasketProductDto product;
  final int count;

  const BasketModelDto({required this.product, required this.count});

  factory BasketModelDto.fromJson(Map<String, dynamic> json) =>
      _$BasketModelDtoFromJson(json);
  Basket toDomain() => Basket(product: product.toDomain(), count: count);
}

@JsonSerializable()
class BasketProductDto {
  final String id;
  final BasketRestaurantDto restaurant;
  final String name;
  @JsonKey(fromJson: pathToUrl)
  final String imgUrl;
  final String detail;
  final int price;

  const BasketProductDto({
    required this.id,
    required this.restaurant,
    required this.name,
    required this.imgUrl,
    required this.detail,
    required this.price,
  });

  factory BasketProductDto.fromJson(Map<String, dynamic> json) =>
      _$BasketProductDtoFromJson(json);
  BasketProduct toDomain() => BasketProduct(
    id: id,
    restaurant: restaurant.toDomain(),
    name: name,
    imgUrl: imgUrl,
    detail: detail,
    price: price,
  );
}

@JsonSerializable()
class BasketRestaurantDto {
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

  const BasketRestaurantDto({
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

  factory BasketRestaurantDto.fromJson(Map<String, dynamic> json) =>
      _$BasketRestaurantDtoFromJson(json);

  BasketRestaurant toDomain() => BasketRestaurant(deliveryFee: deliveryFee);
}
