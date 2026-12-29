import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/user/domain/model/user_me.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_me_dto.g.dart';

@JsonSerializable(createToJson: false)
class UserMeDto {
  final String id;
  final String username;
  final String imageUrl;

  const UserMeDto({
    required this.id,
    required this.username,
    @JsonKey(fromJson: pathToUrl)
    required this.imageUrl
  });

  factory UserMeDto.fromJson(Map<String, dynamic> json) => _$UserMeDtoFromJson(json);
  UserMe toDomain() => UserMe(id: id, username: username, imageUrl: imageUrl);
}
