class BasketBody {
  final List<BasketRequest> basket;
  const BasketBody({required this.basket});
}

class BasketRequest {
  final String productId;
  final int count;

  const BasketRequest({required this.productId, required this.count});
}
