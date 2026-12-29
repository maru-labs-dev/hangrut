import 'package:flutter/services.dart';

class PaymentChannelDatasource {
  final channel = MethodChannel('hangrut/payment');

  Future<Map<String, String>> channelPayment(String orderId, String product, int price) async {
    final result = await channel.invokeMethod('order', {
      'orderId': orderId,
      'product': product,
      'price': price,
    });

    if (result == null) {
      throw PlatformException(code: 'EMPTY_RESULT', message: '결제 결과 null');
    }

    return Map<String, String>.from(result);
  }
}
