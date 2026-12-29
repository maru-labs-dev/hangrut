import 'dart:io';

import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:intl/intl.dart';
const ACCESS_TOKEN = 'ACCESS_TOKEN';
const REFRESH_TOKEN = 'REFRESH_TOKEN';

String localHost() {
  final emulatorIp = '10.0.2.2:3000';
  final simulatorIp = '127.0.0.1:3000';

  // return 'http://127.0.0.1:3000';

  return Platform.isIOS == true ? 'http://$simulatorIp' : 'http://$emulatorIp';
}

String pathToUrl(String url) => '${localHost()}$url';

int totalPrice(List<Basket> item) => item.fold(0, (sum, item) => sum + item.product.price * item.count);

int totalCount(List<Basket> items) =>
    items.map((item) => item.count).fold(0, (sum, count) => sum + count);

int minPrice(List<Product> products) =>
    products.map((item) => item.price).reduce((a, b) => a < b ? a : b);

String createDate() => DateFormat('yyyy.MM.dd (E) HH:mm', 'ko_KR').format(DateTime.now()).toString();

