import 'package:hangrut/user/domain/model/basket_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'basket_request_dto.g.dart';

@JsonSerializable()
class BasketBodyDto {
  final List<BasketRequestDto> basket;
  const BasketBodyDto({required this.basket});

  factory BasketBodyDto.fromJson(Map<String, dynamic> json) =>
      _$BasketBodyDtoFromJson(json);
  Map<String, dynamic> toJson() => _$BasketBodyDtoToJson(this);

  factory BasketBodyDto.fromDomain(BasketBody body) => BasketBodyDto(
      basket: body.basket.map((item) => BasketRequestDto.fromDomain(item)).toList()
  );
}

@JsonSerializable()
class BasketRequestDto {
  final String productId;
  final int count;

  const BasketRequestDto({required this.productId, required this.count});

  factory BasketRequestDto.fromJson(Map<String, dynamic> json) =>
      _$BasketRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$BasketRequestDtoToJson(this);

  factory BasketRequestDto.fromDomain(BasketRequest request) => BasketRequestDto(productId: request.productId, count: request.count);
}
