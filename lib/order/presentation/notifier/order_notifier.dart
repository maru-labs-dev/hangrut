import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/order/data/di/order_provider.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:hangrut/order/domain/model/order_response.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';

class OrderPostNotifier extends AsyncNotifier<OrderResponse?> {
  @override
  FutureOr<OrderResponse?> build() => null;

  Future<void> postOrder({required List<Basket> data, required int deliveryFee}) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(
        () => ref.read(orderUseCaseProvider).postOrder(data: data, deliveryFee: deliveryFee)
    );

    // print(result);

    if (!state.hasError && state.value != null) {
      ref.read(basketProvider.notifier).cleanBasket();
      ref.invalidate(orderGetProvider);
    }
  }
}


class OrderGetNotifier extends AsyncNotifier<GetOrder> {
  @override
  FutureOr<GetOrder> build() => ref.watch(orderUseCaseProvider).getOrder(null, null);

  Future<void> getOrderFetchMore() async {
    if (ref.read(orderFetchMoreProvider)) return;

    final current = state.value;
    if(current == null || !current.meta.hasMore || current.data.isEmpty) return;

    ref.read(orderFetchMoreProvider.notifier).fetchMore(true);

    try {
      final next = await ref.read(orderUseCaseProvider).getOrder(
          current.data.last.id, 20
      );

      state = AsyncData(
        GetOrder(
            meta: next.meta,
            data: [...current.data, ...next.data]
        )
      );
    } catch(e) {
      state = AsyncData(current);
    } finally {
      ref.read(orderFetchMoreProvider.notifier).fetchMore(false);
    }
  }
}

class OrderFetchMoreNotifier extends Notifier<bool> {
  @override
  bool build() => false;
  void fetchMore(bool fetch) => state = fetch;
}