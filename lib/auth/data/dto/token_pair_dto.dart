import 'package:hangrut/auth/domain/model/token_pair.dart';
import 'package:json_annotation/json_annotation.dart';

part 'token_pair_dto.g.dart';

@JsonSerializable()
class TokenPairDto {
  final String accessToken;
  final String refreshToken;

  const TokenPairDto({
    required this.accessToken,
    required this.refreshToken
  });

  factory TokenPairDto.fromJson(Map<String, dynamic> json) => _$TokenPairDtoFromJson(json);
  TokenPair toDomain() => TokenPair(accessToken: accessToken, refreshToken: refreshToken);
}