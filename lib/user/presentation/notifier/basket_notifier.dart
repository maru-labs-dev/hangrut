import 'dart:async';

import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:hangrut/user/domain/model/basket_request.dart';

class BasketNotifier extends AsyncNotifier<List<Basket>> {
  final updateBasketDebounce = Debouncer<void>(
    const Duration(seconds: 1),
    initialValue: null,
    checkEquality: false,
  );

  int _revision = 0;
  Future<void> _saveQueue = Future.value();
  
  @override
  FutureOr<List<Basket>> build() {
    final subscription = updateBasketDebounce.values.listen((_) {
      _saveQueue = _saveQueue.then((_) => _saveBasket());
    });

    ref.onDispose(subscription.cancel);

    return ref.watch(basketUseCaseProvider).getBasket();
  }

  Future<bool> patchBasket({
    required BasketBody basketBody,
    BasketProduct? newProduct,
  }) async {
    final current = state.value ?? [];

    final basket = ref.read(basketUseCaseProvider).makeBasket(
        basketBody: basketBody,
        currentBasket: current,
        newProduct: newProduct
    );

    state = AsyncData(basket);
    _revision++;

    updateBasketDebounce.setValue(null);
    return true;
  }

  Future<void> _saveBasket() async {
    final revisionAtRequest = _revision;
    final current = state.value ?? [];

    final requestItems = current.map(
        (item) {
          return BasketRequest(productId: item.product.id, count: item.count);
        }
    ).toList();

    try {
      final update = await ref.read(basketUseCaseProvider)
      .patchBasket(BasketBody(basket: requestItems));

      if (revisionAtRequest == _revision) {
        state = AsyncData(update);
      }
    } catch(e) {
      if (revisionAtRequest == _revision) {
        ref.read(basketSaveFailureProvider.notifier).notifierFailure();
        try {
          final serverBasket = await ref
              .read(basketUseCaseProvider)
              .getBasket();

          if (revisionAtRequest == _revision) {
            state = AsyncData(serverBasket);
          }
        } catch(_) {}
      }
    }
  }

  Future<bool> changeCount({
    required String productId,
    required int count,
  }) async {
    final current = state.value ?? [];

    final basketBody = ref.read(basketUseCaseProvider).changeCount(
        basketList: current,
        productId: productId,
        count: count
    );

    return patchBasket(basketBody: basketBody);
  }

  Future<bool> addToBasket({
    required Product product,
    required int deliveryFee
}) async {
    final current = state.value;
    if (current == null) return false;
    
    final data = ref
        .read(basketUseCaseProvider)
        .addToBasket(
          basketList: current,
          product: product,
          deliveryFee: deliveryFee,
        );
    
    return patchBasket(
      basketBody: data.body,
      newProduct: data.products
    );
  }

  Future<bool> cleanBasket() => patchBasket(basketBody: BasketBody(basket: []));
}