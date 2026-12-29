// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$OrderRequestDtoToJson(OrderRequestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'products': instance.products,
      'totalPrice': instance.totalPrice,
      'createdAt': instance.createdAt,
    };

Map<String, dynamic> _$OrderProductsRequestDtoToJson(
  OrderProductsRequestDto instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'count': instance.count,
};
