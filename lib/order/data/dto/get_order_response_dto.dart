import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_order_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class GetOrderResponseDto {
  final GetOrderMetaDto meta;
  final List<GetOrderDataDto> data;

  const GetOrderResponseDto({required this.meta, required this.data});

  factory GetOrderResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GetOrderResponseDtoFromJson(json);
  GetOrder toDomain() => GetOrder(
    meta: meta.toDomain(),
    data: data.map((item) => item.toDomain()).toList(),
  );
}

@JsonSerializable(createToJson: false)
class GetOrderMetaDto {
  final int count;
  final bool hasMore;

  const GetOrderMetaDto({required this.count, required this.hasMore});

  factory GetOrderMetaDto.fromJson(Map<String, dynamic> json) =>
      _$GetOrderMetaDtoFromJson(json);
  GetOrderMeta toDomain() => GetOrderMeta(count: count, hasMore: hasMore);
}

@JsonSerializable(createToJson: false)
class GetOrderDataDto {
  final String id;
  final GetOrderRestaurantDto restaurant;
  final List<GetOrderProductsDto> products;
  final int totalPrice;
  final String createdAt;

  const GetOrderDataDto({
    required this.id,
    required this.restaurant,
    required this.products,
    required this.totalPrice,
    required this.createdAt,
  });

  factory GetOrderDataDto.fromJson(Map<String, dynamic> json) =>
      _$GetOrderDataDtoFromJson(json);
  GetOrderData toDomain() => GetOrderData(
    id: id,
    restaurant: restaurant.toDomain(),
    products: products.map((item) => item.toDomain()).toList(),
    totalPrice: totalPrice,
    createdAt: createdAt,
  );
}

@JsonSerializable(createToJson: false)
class GetOrderRestaurantDto {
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

  const GetOrderRestaurantDto({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.tags,
    required this.priceRange,
    required this.ratings,
    required this.ratingsCount,
    required this.deliveryTime,
    required this.deliveryFee,
  });

  factory GetOrderRestaurantDto.fromJson(Map<String, dynamic> json) =>
      _$GetOrderRestaurantDtoFromJson(json);
  GetOrderRestaurant toDomain() =>
      GetOrderRestaurant(id: id, name: name, deliveryFee: deliveryFee);
}

@JsonSerializable(createToJson: false)
class GetOrderProductsDto {
  final GetOrderProductDto product;
  final int count;

  const GetOrderProductsDto({required this.product, required this.count});

  factory GetOrderProductsDto.fromJson(Map<String, dynamic> json) =>
      _$GetOrderProductsDtoFromJson(json);
  GetOrderProducts toDomain() =>
      GetOrderProducts(product: product.toDomain(), count: count);
}

@JsonSerializable(createToJson: false)
class GetOrderProductDto {
  final String id;
  final String name;
  final String detail;
  @JsonKey(fromJson: pathToUrl)
  final String imgUrl;
  final int price;

  const GetOrderProductDto({
    required this.id,
    required this.name,
    required this.detail,
    required this.imgUrl,
    required this.price,
  });

  factory GetOrderProductDto.fromJson(Map<String, dynamic> json) =>
      _$GetOrderProductDtoFromJson(json);
  GetOrderProduct toDomain() =>
      GetOrderProduct(id: id, name: name, imgUrl: imgUrl, price: price);
}
