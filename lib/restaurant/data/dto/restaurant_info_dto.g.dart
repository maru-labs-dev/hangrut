// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_info_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestaurantInfoDto _$RestaurantInfoDtoFromJson(Map<String, dynamic> json) =>
    RestaurantInfoDto(
      id: json['id'] as String,
      name: json['name'] as String,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      thumbUrl: pathToUrl(json['thumbUrl'] as String),
      priceRange: json['priceRange'] as String,
      ratings: (json['ratings'] as num).toDouble(),
      ratingsCount: (json['ratingsCount'] as num).toInt(),
      deliveryTime: (json['deliveryTime'] as num).toInt(),
      deliveryFee: (json['deliveryFee'] as num).toInt(),
      detail: json['detail'] as String,
      products: (json['products'] as List<dynamic>)
          .map((e) => RestaurantProductsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

RestaurantProductsDto _$RestaurantProductsDtoFromJson(
  Map<String, dynamic> json,
) => RestaurantProductsDto(
  id: json['id'] as String,
  restaurant: RestaurantDataDto.fromJson(
    json['restaurant'] as Map<String, dynamic>,
  ),
  name: json['name'] as String,
  detail: json['detail'] as String,
  imgUrl: pathToUrl(json['imgUrl'] as String),
  price: (json['price'] as num).toInt(),
);
