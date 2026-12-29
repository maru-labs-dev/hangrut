// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_model_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BasketModelDto _$BasketModelDtoFromJson(Map<String, dynamic> json) =>
    BasketModelDto(
      product: BasketProductDto.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$BasketModelDtoToJson(BasketModelDto instance) =>
    <String, dynamic>{'product': instance.product, 'count': instance.count};

BasketProductDto _$BasketProductDtoFromJson(Map<String, dynamic> json) =>
    BasketProductDto(
      id: json['id'] as String,
      restaurant: BasketRestaurantDto.fromJson(
        json['restaurant'] as Map<String, dynamic>,
      ),
      name: json['name'] as String,
      imgUrl: pathToUrl(json['imgUrl'] as String),
      detail: json['detail'] as String,
      price: (json['price'] as num).toInt(),
    );

Map<String, dynamic> _$BasketProductDtoToJson(BasketProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'restaurant': instance.restaurant,
      'name': instance.name,
      'imgUrl': instance.imgUrl,
      'detail': instance.detail,
      'price': instance.price,
    };

BasketRestaurantDto _$BasketRestaurantDtoFromJson(Map<String, dynamic> json) =>
    BasketRestaurantDto(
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

Map<String, dynamic> _$BasketRestaurantDtoToJson(
  BasketRestaurantDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'thumbUrl': instance.thumbUrl,
  'tags': instance.tags,
  'priceRange': instance.priceRange,
  'ratings': instance.ratings,
  'ratingsCount': instance.ratingsCount,
  'deliveryTime': instance.deliveryTime,
  'deliveryFee': instance.deliveryFee,
};
