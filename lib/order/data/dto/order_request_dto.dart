import 'package:hangrut/order/domain/model/order_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_request_dto.g.dart';

@JsonSerializable(createFactory: false)
class OrderRequestDto {
  final String id;
  final List<OrderProductsRequestDto> products;
  final int totalPrice;
  final String createdAt;

  const OrderRequestDto({
    required this.id,
    required this.products,
    required this.totalPrice,
    required this.createdAt
  });

  Map<String, dynamic> toJson() => _$OrderRequestDtoToJson(this);
  factory OrderRequestDto.fromDomain(OrderRequest request) => OrderRequestDto(
      id: request.id,
      products: request.products.map(
          (item) => OrderProductsRequestDto.fromDomain(item)
      ).toList(),
      totalPrice: request.totalPrice,
      createdAt: request.createdAt.toString()
  );
}

@JsonSerializable(createFactory: false)
class OrderProductsRequestDto {
  final String productId;
  final int count;
  
  const OrderProductsRequestDto({
    required this.productId,
    required this.count
  });

  Map<String, dynamic> toJson() => _$OrderProductsRequestDtoToJson(this);
  factory OrderProductsRequestDto.fromDomain(OrderProductsRequest request) => OrderProductsRequestDto(productId: request.productId, count: request.count);
}