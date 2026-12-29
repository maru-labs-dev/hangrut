import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'restaurant_dto.g.dart';

@JsonSerializable(createToJson: false)
class RestaurantDto {
  final RestaurantMetaDto meta;
  final List<RestaurantDataDto> data;

  const RestaurantDto({required this.meta, required this.data});

  factory RestaurantDto.fromJson(Map<String, dynamic> json) =>
      _$RestaurantDtoFromJson(json);
  Restaurant toDomain() => Restaurant(
    meta: meta.toDomain(),
    data: data.map((item) => item.toDomain()).toList(),
  );
}

@JsonSerializable(createToJson: false)
class RestaurantMetaDto {
  final int count;
  final bool hasMore;

  const RestaurantMetaDto({required this.count, required this.hasMore});

  factory RestaurantMetaDto.fromJson(Map<String, dynamic> json) =>
      _$RestaurantMetaDtoFromJson(json);
  RestaurantMeta toDomain() => RestaurantMeta(count: count, hasMore: hasMore);
}

@JsonSerializable(createToJson: false)
class RestaurantDataDto {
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

  const RestaurantDataDto({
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

  factory RestaurantDataDto.fromJson(Map<String, dynamic> json) =>
      _$RestaurantDataDtoFromJson(json);
  RestaurantData toDomain() => RestaurantData(
    id: id,
    name: name,
    thumbUrl: thumbUrl,
    tags: tags,
    priceRange: priceRange,
    ratings: ratings,
    ratingsCount: ratingsCount,
    deliveryTime: deliveryTime,
    deliveryFee: deliveryFee,
  );
}
