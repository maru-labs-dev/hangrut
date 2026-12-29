// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderResponseDto _$OrderResponseDtoFromJson(Map<String, dynamic> json) =>
    OrderResponseDto(
      id: json['id'] as String,
      products: (json['products'] as List<dynamic>)
          .map(
            (e) => OrderProductsResponseDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      restaurant: OrderRestaurantResponseDto.fromJson(
        json['restaurant'] as Map<String, dynamic>,
      ),
      totalPrice: (json['totalPrice'] as num).toInt(),
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$OrderResponseDtoToJson(OrderResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'products': instance.products,
      'restaurant': instance.restaurant,
      'totalPrice': instance.totalPrice,
      'createdAt': instance.createdAt,
    };

OrderProductsResponseDto _$OrderProductsResponseDtoFromJson(
  Map<String, dynamic> json,
) => OrderProductsResponseDto(
  product: OrderProductResponseDto.fromJson(
    json['product'] as Map<String, dynamic>,
  ),
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$OrderProductsResponseDtoToJson(
  OrderProductsResponseDto instance,
) => <String, dynamic>{'product': instance.product, 'count': instance.count};

OrderProductResponseDto _$OrderProductResponseDtoFromJson(
  Map<String, dynamic> json,
) => OrderProductResponseDto(
  id: json['id'] as String,
  name: json['name'] as String,
  imgUrl: pathToUrl(json['imgUrl'] as String),
  detail: json['detail'] as String,
  price: (json['price'] as num).toInt(),
);

Map<String, dynamic> _$OrderProductResponseDtoToJson(
  OrderProductResponseDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'imgUrl': instance.imgUrl,
  'detail': instance.detail,
  'price': instance.price,
};

OrderRestaurantResponseDto _$OrderRestaurantResponseDtoFromJson(
  Map<String, dynamic> json,
) => OrderRestaurantResponseDto(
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

Map<String, dynamic> _$OrderRestaurantResponseDtoToJson(
  OrderRestaurantResponseDto instance,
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
