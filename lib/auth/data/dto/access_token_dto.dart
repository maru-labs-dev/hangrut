import 'package:hangrut/auth/domain/model/access_token.dart';
import 'package:json_annotation/json_annotation.dart';

part 'access_token_dto.g.dart';

@JsonSerializable()
class AccessTokenDto {
  final String accessToken;

  const AccessTokenDto({required this.accessToken});

  factory AccessTokenDto.fromJson(Map<String, dynamic> json) => _$AccessTokenDtoFromJson(json);
  AccessToken toDomain() => AccessToken(accessToken: accessToken);
}