// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_order_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOrderResponseDto _$GetOrderResponseDtoFromJson(Map<String, dynamic> json) =>
    GetOrderResponseDto(
      meta: GetOrderMetaDto.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) => GetOrderDataDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

GetOrderMetaDto _$GetOrderMetaDtoFromJson(Map<String, dynamic> json) =>
    GetOrderMetaDto(
      count: (json['count'] as num).toInt(),
      hasMore: json['hasMore'] as bool,
    );

GetOrderDataDto _$GetOrderDataDtoFromJson(Map<String, dynamic> json) =>
    GetOrderDataDto(
      id: json['id'] as String,
      restaurant: GetOrderRestaurantDto.fromJson(
        json['restaurant'] as Map<String, dynamic>,
      ),
      products: (json['products'] as List<dynamic>)
          .map((e) => GetOrderProductsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalPrice: (json['totalPrice'] as num).toInt(),
      createdAt: json['createdAt'] as String,
    );

GetOrderRestaurantDto _$GetOrderRestaurantDtoFromJson(
  Map<String, dynamic> json,
) => GetOrderRestaurantDto(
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

GetOrderProductsDto _$GetOrderProductsDtoFromJson(Map<String, dynamic> json) =>
    GetOrderProductsDto(
      product: GetOrderProductDto.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      count: (json['count'] as num).toInt(),
    );

GetOrderProductDto _$GetOrderProductDtoFromJson(Map<String, dynamic> json) =>
    GetOrderProductDto(
      id: json['id'] as String,
      name: json['name'] as String,
      detail: json['detail'] as String,
      imgUrl: pathToUrl(json['imgUrl'] as String),
      price: (json['price'] as num).toInt(),
    );
