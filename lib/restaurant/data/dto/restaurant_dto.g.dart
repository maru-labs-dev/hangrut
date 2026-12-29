// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestaurantDto _$RestaurantDtoFromJson(Map<String, dynamic> json) =>
    RestaurantDto(
      meta: RestaurantMetaDto.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) => RestaurantDataDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

RestaurantMetaDto _$RestaurantMetaDtoFromJson(Map<String, dynamic> json) =>
    RestaurantMetaDto(
      count: (json['count'] as num).toInt(),
      hasMore: json['hasMore'] as bool,
    );

RestaurantDataDto _$RestaurantDataDtoFromJson(Map<String, dynamic> json) =>
    RestaurantDataDto(
      id: json['id'] as String,
      name: json['name'] as String,
      thumbUrl: pathToUrl(json['thumbUrl'] as String),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      priceRange: json['priceRange'] as String,
      ratings: (json['ratings'] as num).toDouble(),
      ratingsCount: (json['ratingsCount'] as num).toInt(),
      deliveryTime: (json['deliveryTime'] as num).toInt(),
      deliveryFee: (json['deliveryFee'] as num).toInt(),
    );
