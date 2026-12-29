import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/restaurant/di/restaurant_provider.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';

typedef RestaurantQuery = ({String? after, int? count});

class RestaurantNotifier extends AsyncNotifier<Restaurant> {
  @override
  FutureOr<Restaurant> build() {
    return ref
        .watch(restaurantUseCaseProvider)
        .getRestaurantData(after: null, count: null);
  }

  Future<void> fetchMore() async {
    if(ref.read(restaurantFetchMoreProvider)) return;

    final current = state.value;
    if(current == null || !current.meta.hasMore || current.data.isEmpty) return;

    ref.read(restaurantFetchMoreProvider.notifier).setFetching(true);
    try {
      final next = await ref.read(restaurantUseCaseProvider).getRestaurantData(after: current.data.last.id, count: 20);

      state = AsyncData(
          Restaurant(
              meta: next.meta,
              data: [...current.data, ...next.data]
          )
      );

      ref.read(restaurantFetchMoreProvider.notifier).setFetching(false);
    } catch(e) {
      state = AsyncData(current);
    } finally {
      ref.read(restaurantFetchMoreProvider.notifier).setFetching(false);
    }
  }
}

class RestaurantFetchMoreNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setFetching(bool fetching) {
    state = fetching;
  }
}

class RestaurantInfoNotifier extends AsyncNotifier<RestaurantInfo> {
  final String rid;

  RestaurantInfoNotifier(this.rid);

  @override
  FutureOr<RestaurantInfo> build() {
    return ref.watch(restaurantUseCaseProvider).getRestaurantInfo(rid);
  }
}
