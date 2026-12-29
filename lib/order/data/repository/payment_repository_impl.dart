import 'package:hangrut/order/data/datasource/payment_channel_datasource.dart';
import 'package:hangrut/order/domain/repository/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentChannelDatasource remote;

  PaymentRepositoryImpl(this.remote);

  @override
  Future<Map<String, String>> channelPayment(String orderId, String product, int price) {
    return remote.channelPayment(orderId, product, price);
  }
}