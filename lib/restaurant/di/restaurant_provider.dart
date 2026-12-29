import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/common/dio/api_dio.dart';
import 'package:hangrut/restaurant/data/api/restaurant_api.dart';
import 'package:hangrut/restaurant/data/datasource/restaurant_remote_datasource.dart';
import 'package:hangrut/restaurant/data/repository/restaurant_repository_impl.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/restaurant/domain/repository/restaurant_repository.dart';
import 'package:hangrut/restaurant/domain/usecase/restaurant_usecase.dart';
import 'package:hangrut/restaurant/presentation/notifier/restaurant_notifier.dart';

final restaurantApiProvider = Provider<RestaurantApi>(
  (ref) => RestaurantApi(ref.watch(apiProvider)),
);

final restaurantDataSourceProvider = Provider<RestaurantRemoteDataSource>(
  (ref) => RestaurantRemoteDataSource(ref.watch(restaurantApiProvider)),
);

final restaurantRepositoryProvider = Provider<RestaurantRepository>(
  (ref) => RestaurantRepositoryImpl(ref.watch(restaurantDataSourceProvider)),
);

final restaurantUseCaseProvider = Provider<RestaurantUseCase>(
  (ref) => RestaurantUseCase(ref.watch(restaurantRepositoryProvider)),
);

final restaurantProvider =
    AsyncNotifierProvider<RestaurantNotifier, Restaurant>(
        RestaurantNotifier.new
    );

final restaurantFetchMoreProvider = NotifierProvider<RestaurantFetchMoreNotifier, bool>(
    RestaurantFetchMoreNotifier.new
);

final restaurantInfoProvider =
    AsyncNotifierProvider.family<
      RestaurantInfoNotifier,
      RestaurantInfo,
      String
    >(RestaurantInfoNotifier.new);
