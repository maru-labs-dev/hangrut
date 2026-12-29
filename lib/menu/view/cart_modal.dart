import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/common/view/show_dialog.dart';
import 'package:hangrut/menu/view/cart_item.dart';
import 'package:hangrut/order/data/di/order_provider.dart';
import 'package:hangrut/order/domain/usecase/order_usecase.dart';
import 'package:hangrut/order/view/receipt_screen.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class CartModel extends ConsumerWidget {
  const CartModel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(basketProvider).value ?? [];

    final deliveryFee = data.isEmpty
        ? 0
        : data.first.product.restaurant.deliveryFee;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 20.w + MediaQuery.viewPaddingOf(context).bottom),
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height / 1.8,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '장바구니',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                  TextButton(
                    onPressed: () async {
                      final clearState = await showHangrutDialog(
                        context: context,
                        content: '장바구니를 비우시겠습니까?',
                        negativeText: '취소',
                        positiveText: '비우기',
                      );

                      if (clearState == true && context.mounted) {
                        ref.read(basketProvider.notifier).cleanBasket();
                        context.pop();
                      }
                    },
                    child: Text(
                      '비우기',
                      style: TextStyle(fontSize: 16, color: inkMuted),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemBuilder: (_, index) => CartItem(
                  product: data[index].product,
                  count: data[index].count,
                  itemLength: data.length,
                ),
                separatorBuilder: (_, _) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: const Divider(height: 1, thickness: 1, color: line),
                ),
                itemCount: data.length,
              ),
            ),
            _PayInfo(
              deliveryFee: deliveryFee,
              totalPrice: totalPrice(data) + deliveryFee,
            ),
            const SizedBox(height: 8),
            _OrderButton(data: data, deliveryFee: deliveryFee),
          ],
        ),
      ),
    );
  }
}

class _PayInfo extends StatelessWidget {
  final int deliveryFee;
  final int totalPrice;

  const _PayInfo({
    super.key,
    required this.deliveryFee,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        spacing: 8,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('배달비', style: TextStyle(fontSize: 16)),
              Text(
                '${NumberFormat('#,###').format(deliveryFee)}원',
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          const Divider(height: 1, thickness: 1, color: line),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '총 주문금액',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              Text(
                '${NumberFormat('#,###').format(totalPrice)}원',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OrderButton extends ConsumerWidget {
  final List<Basket> data;
  final int deliveryFee;

  const _OrderButton({
    super.key,
    required this.data,
    required this.deliveryFee,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(orderPostProvider).isLoading;

    return Align(
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        child: FilledButton(
          onPressed: isLoading
              ? null
              : () async {
                  await ref.read(orderPostProvider.notifier)
                      .postOrder(data: data, deliveryFee: deliveryFee);

                  if (!context.mounted) return;

                  final orderState = ref.read(orderPostProvider);
                  if (!orderState.hasError && orderState.value != null) {
                    context.goNamed(ReceiptScreen.routerName);
                  } else if (orderState.hasError) {
                    final error = orderState.error;
                    final message = error is PaymentFailException ? error.message : '주문 실패';

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(message)));
                  }
                },
          style: FilledButton.styleFrom(
            backgroundColor: saffron,
            foregroundColor: Colors.white,
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(color: Colors.white),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Stack(
                    alignment: AlignmentGeometry.center,
                    children: [
                      Center(
                        child: Text('주문하기', style: TextStyle(fontSize: 19)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '${NumberFormat('#,###').format(totalPrice(data) + deliveryFee)}원',
                            style: TextStyle(fontSize: 19),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
