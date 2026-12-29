import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hangrut/auth/data/api/auth_api.dart';
import 'package:hangrut/auth/data/datasource/auth_remote_data_source.dart';
import 'package:hangrut/auth/data/repository/auth_repository_impl.dart';
import 'package:hangrut/auth/data/storage/token_storage.dart';
import 'package:hangrut/auth/domain/model/token_pair.dart';
import 'package:hangrut/auth/domain/repository/auth_repository.dart';
import 'package:hangrut/auth/domain/usecase/login_usecase.dart';
import 'package:hangrut/auth/presentation/notifier/login_notifier.dart';
import 'package:hangrut/common/dio/login_dio.dart';

final authApiProvider = Provider<AuthApi>(
  (ref) => AuthApi(ref.watch(loginDioProvider)),
);

final authDataSourceProvider = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSource(ref.watch(authApiProvider)),
);

final storageProvider = Provider<FlutterSecureStorage>(
    (ref) => const FlutterSecureStorage()
);

final tokenStorageProvider = Provider<TokenStorage>(
    (ref) => TokenStorage(ref.watch(storageProvider))
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
      remote: ref.watch(authDataSourceProvider),
      storage: ref.watch(tokenStorageProvider)
  ),
);

final loginUseCaseProvider = Provider<LoginUseCase>(
  (ref) => LoginUseCase(ref.watch(authRepositoryProvider))
);

final loginProvider = AsyncNotifierProvider<LoginNotifier, TokenPair?>(
  LoginNotifier.new
);

final loggedInProvider = StateProvider<bool>((ref) => false);