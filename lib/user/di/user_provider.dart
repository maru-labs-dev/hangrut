import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/common/dio/api_dio.dart';
import 'package:hangrut/user/data/api/user_api.dart';
import 'package:hangrut/user/data/datasource/user_remote_data_source.dart';
import 'package:hangrut/user/domain/model/user_me.dart';
import 'package:hangrut/user/domain/repository/user_repository.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:hangrut/user/data/repository/user_repository_impl.dart';
import 'package:hangrut/user/domain/usecase/basket_usecase.dart';
import 'package:hangrut/user/domain/usecase/user_usecase.dart';
import 'package:hangrut/user/presentation/notifier/user_failure_notifier.dart';
import 'package:hangrut/user/presentation/notifier/basket_notifier.dart';
import 'package:hangrut/user/presentation/notifier/user_notifier.dart';

final userApiProvider = Provider<UserApi>(
  (ref) => UserApi(ref.watch(apiProvider)),
);

final userDataSourceProvider = Provider<UserRemoteDataSource>(
  (ref) => UserRemoteDataSource(ref.watch(userApiProvider)),
);

final userRepositoryProvider = Provider<UserRepository>(
  (ref) => UserRepositoryImpl(ref.watch(userDataSourceProvider)),
);

final basketUseCaseProvider = Provider<BasketUseCase>(
  (ref) => BasketUseCase(ref.watch(userRepositoryProvider)),
);

final userUseCaseProvider = Provider<UserUseCase>(
    (ref) => UserUseCase(ref.watch(userRepositoryProvider))
);

final basketProvider =
    AsyncNotifierProvider<BasketNotifier, List<Basket>>(
      BasketNotifier.new,
    );

final basketSaveFailureProvider = NotifierProvider<BasketSaveFailureNotifier, int>(
  BasketSaveFailureNotifier.new
);

final userProvider = AsyncNotifierProvider<UserNotifier, UserMe>(
  UserNotifier.new
);