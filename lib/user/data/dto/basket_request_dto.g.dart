// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BasketBodyDto _$BasketBodyDtoFromJson(Map<String, dynamic> json) =>
    BasketBodyDto(
      basket: (json['basket'] as List<dynamic>)
          .map((e) => BasketRequestDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BasketBodyDtoToJson(BasketBodyDto instance) =>
    <String, dynamic>{'basket': instance.basket};

BasketRequestDto _$BasketRequestDtoFromJson(Map<String, dynamic> json) =>
    BasketRequestDto(
      productId: json['productId'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$BasketRequestDtoToJson(BasketRequestDto instance) =>
    <String, dynamic>{'productId': instance.productId, 'count': instance.count};
