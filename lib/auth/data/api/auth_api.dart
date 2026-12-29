import 'package:dio/dio.dart';
import 'package:hangrut/auth/data/dto/access_token_dto.dart';
import 'package:hangrut/auth/data/dto/token_pair_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String baseUrl}) = _AuthApi;

  @POST('/auth/login')
  Future<TokenPairDto> login({
    @Header('authorization') required String basicToken,
  });

  @POST('/auth/token')
  Future<AccessTokenDto> token({
    @Header('authorization') required String bearerToken,
  });
}
