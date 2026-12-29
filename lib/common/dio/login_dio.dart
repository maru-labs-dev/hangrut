import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/common/utils/data.dart';

final loginDioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: localHost()));
  dio.interceptors.add(LoginInterceptor());
  return dio;
});

class LoginInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print(err);
    handler.next(err);
  }
}
