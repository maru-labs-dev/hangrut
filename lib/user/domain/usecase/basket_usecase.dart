import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/user/domain/model/basket_request.dart';
import 'package:hangrut/user/domain/repository/user_repository.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';

typedef AddToBasketResponse = ({BasketBody body, BasketProduct? products});

class BasketUseCase {
  final UserRepository repository;
  BasketUseCase(this.repository);

  Future<List<Basket>> getBasket() => repository.getBasket();
  Future<List<Basket>> patchBasket(BasketBody basket) => repository.patchBasket(basket);

  List<Basket> makeBasket({
    required BasketBody basketBody,
    required List<Basket> currentBasket,
    required BasketProduct? newProduct
  }) {
    final next = currentBasket
        .where(
        (item) => basketBody.basket.any(
            (e) => e.productId == item.product.id
        )
    ).map(
        (item) {
          final basketRequest = basketBody.basket.where(
              (e) => e.productId == item.product.id
          );

          return Basket(product: item.product, count: basketRequest.first.count);
        }
    )
    .where((item) => item.count > 0)
    .toList();

    if (newProduct != null) {
      final alreadyIn = next.any(
          (item) => item.product.id == newProduct.id
      );

      if (!alreadyIn) next.add(Basket(product: newProduct, count: 1));
    }

    return next;
  }

  BasketBody changeCount({
    required List<Basket> basketList,
    required String productId,
    required int count}) {
    final requestItem = basketList.map(
        (item) => BasketRequest(
            productId: item.product.id,
            count: item.product.id == productId ? count : item.count
        )
    ).toList();

    return BasketBody(basket: requestItem);
  }

  AddToBasketResponse addToBasket({
    required List<Basket> basketList,
    required Product product,
    required int deliveryFee,
  }) {
    final requestItems = basketList
        .map(
          (item) => BasketRequest(
            productId: item.product.id,
            count: item.product.id == product.id ? item.count + 1 : item.count,
          ),
        )
        .toList();

    final isAlreadyInBasket = basketList.any(
      (item) => item.product.id == product.id,
    );

    if (!isAlreadyInBasket) {
      requestItems.add(BasketRequest(productId: product.id, count: 1));
    }

    return (
      body: BasketBody(basket: requestItems),
      products: isAlreadyInBasket
          ? null
          : BasketProduct(
              id: product.id,
              restaurant: BasketRestaurant(deliveryFee: deliveryFee),
              name: product.name,
              imgUrl: product.imgUrl,
              detail: product.detail,
              price: product.price,
            ),
    );
  }
}