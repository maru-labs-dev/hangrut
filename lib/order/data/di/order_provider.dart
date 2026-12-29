import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/common/dio/api_dio.dart';
import 'package:hangrut/order/data/api/order_api.dart';
import 'package:hangrut/order/data/datasource/order_remote_datasource.dart';
import 'package:hangrut/order/data/datasource/payment_channel_datasource.dart';
import 'package:hangrut/order/data/repository/order_repository_impl.dart';
import 'package:hangrut/order/data/repository/payment_repository_impl.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:hangrut/order/domain/model/order_response.dart';
import 'package:hangrut/order/domain/repository/order_repository.dart';
import 'package:hangrut/order/domain/repository/payment_repository.dart';
import 'package:hangrut/order/domain/usecase/order_usecase.dart';
import 'package:hangrut/order/presentation/notifier/order_notifier.dart';

final orderApiProvider = Provider<OrderApi>(
  (ref) => OrderApi(ref.watch(apiProvider)),
);

final orderRemoteProvider = Provider<OrderRemoteDataSource>(
  (ref) => OrderRemoteDataSource(ref.watch(orderApiProvider)),
);

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => OrderRepositoryImpl(ref.watch(orderRemoteProvider)),
);

final paymentChannelRemoteProvider = Provider<PaymentChannelDatasource>(
        (ref) => PaymentChannelDatasource()
);

final paymentRepositoryProvider = Provider<PaymentRepository>(
    (ref) => PaymentRepositoryImpl(ref.watch(paymentChannelRemoteProvider))
);

final orderUseCaseProvider = Provider<OrderUseCase>(
  (ref) => OrderUseCase(
    orderRepository: ref.watch(orderRepositoryProvider),
    channelRepository: ref.watch(paymentRepositoryProvider),
  ),
);

final orderPostProvider = AsyncNotifierProvider<OrderPostNotifier, OrderResponse?>(
  OrderPostNotifier.new,
);

final orderFetchMoreProvider = NotifierProvider<OrderFetchMoreNotifier, bool>(
  OrderFetchMoreNotifier.new
);

final orderGetProvider = AsyncNotifierProvider<OrderGetNotifier, GetOrder>(
  OrderGetNotifier.new
);