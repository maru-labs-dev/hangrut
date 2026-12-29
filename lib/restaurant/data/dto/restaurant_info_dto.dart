import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/restaurant/data/dto/restaurant_dto.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:json_annotation/json_annotation.dart';

part 'restaurant_info_dto.g.dart';

@JsonSerializable(createToJson: false)
class RestaurantInfoDto {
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
  final String detail;
  final List<RestaurantProductsDto> products;

  RestaurantInfoDto({
    required this.id,
    required this.name,
    required this.tags,
    required this.thumbUrl,
    required this.priceRange,
    required this.ratings,
    required this.ratingsCount,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.detail,
    required this.products,
  });

  factory RestaurantInfoDto.fromJson(Map<String, dynamic> json) =>
      _$RestaurantInfoDtoFromJson(json);

  RestaurantInfo toDomain() => RestaurantInfo(
    id: id,
    name: name,
    thumbUrl: thumbUrl,
    tags: tags,
    priceRange: priceRange,
    ratings: ratings,
    ratingsCount: ratingsCount,
    deliveryTime: deliveryTime,
    deliveryFee: deliveryFee,
    detail: detail,
    product: products.map((item) => item.toDomain()).toList(),
  );
}

@JsonSerializable(createToJson: false)
class RestaurantProductsDto {
  final String id;
  final RestaurantDataDto restaurant;
  final String name;
  final String detail;
  @JsonKey(fromJson: pathToUrl)
  final String imgUrl;
  final int price;

  RestaurantProductsDto({
    required this.id,
    required this.restaurant,
    required this.name,
    required this.detail,
    required this.imgUrl,
    required this.price,
  });

  factory RestaurantProductsDto.fromJson(Map<String, dynamic> json) =>
      _$RestaurantProductsDtoFromJson(json);

  Product toDomain() => Product(
    id: id,
    name: name,
    detail: detail,
    imgUrl: imgUrl,
    price: price,
  );
}
