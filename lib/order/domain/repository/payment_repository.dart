abstract interface class PaymentRepository {
  Future<Map<String, String>> channelPayment(String orderId, String product, int price);
}