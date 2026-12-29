import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/auth/di/auth_provider.dart';
import 'package:hangrut/auth/domain/repository/auth_repository.dart';
import 'package:hangrut/common/utils/data.dart';

final apiProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: localHost()));
  dio.interceptors.add(
    CustomInterceptor(
      repository: ref.watch(authRepositoryProvider),
      onUnauthorized: () => ref.read(loginProvider.notifier).logout(),
    ),
  );
  return dio;
});

class CustomInterceptor extends Interceptor {
  final AuthRepository repository;
  final void Function() onUnauthorized;

  const CustomInterceptor({
    required this.repository,
    required this.onUnauthorized,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final tokenPair = await repository.read();
    if (tokenPair?.accessToken != null) {
      options.headers['authorization'] = 'Bearer ${tokenPair?.accessToken}';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != 401) return handler.next(err);
    
    final tokenPair = await repository.read();
    if (tokenPair == null) return handler.next(err);

    final String accessToken;

    try {
      accessToken = await repository.saveAccessToken(tokenPair.refreshToken);
    } on DioException catch(e) {
      if (e.response?.statusCode == 401) onUnauthorized();
      return handler.next(err);
    } catch (e) {
      return handler.next(err);
    }

    final options = err.requestOptions;
    options.headers['authorization'] = 'Bearer $accessToken';

    try {
      final response = await Dio().fetch(options);
      handler.resolve(response);
    } on DioException catch (e) {
      if(e.response?.statusCode == 401) onUnauthorized();
      handler.next(err);
    }
  }
}
