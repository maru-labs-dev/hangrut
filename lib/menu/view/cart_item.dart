import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/common/view/show_dialog.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:hangrut/user/domain/model/basket_product.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class CartItem extends StatelessWidget {
  final BasketProduct product;
  final int count;
  final int itemLength;

  const CartItem({
    super.key,
    required this.product,
    required this.count,
    required this.itemLength
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            product.imgUrl,
            width: 80,
            height: 70,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 3,
            children: [
              Text(
                product.name,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
              ),
              Text(product.detail, maxLines: 1, overflow: TextOverflow.ellipsis,),
              Text(
                '${NumberFormat('#,###').format(product.price)}원',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.circular(8),
            border: Border.all(color: line),
          ),
          child: _CalculationButtonContainer(productId: product.id, count: count, itemLength: itemLength,),
        ),
      ],
    );
  }
}

class _CalculationButtonContainer extends ConsumerWidget {
  final String productId;
  final int count;
  final int itemLength;

  const _CalculationButtonContainer({
    super.key,
    required this.productId,
    required this.count,
    required this.itemLength
  });

  static final _buttonStyle = TextButton.styleFrom(
    padding: EdgeInsetsGeometry.zero,
    minimumSize: Size.zero,
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextButton(
              onPressed: () async {
                final current = count - 1;
                bool closeModal = false;

                if (current == 0) {
                  final clearState = await showHangrutDialog(
                      context: context,
                      content: '목록에서 삭제하시겠습니까?',
                      negativeText: '취소',
                      positiveText: '삭제'
                  );

                  if (clearState != true) return;
                  closeModal = itemLength == 1;
                }

                ref.read(basketProvider.notifier)
                    .changeCount(productId: productId, count: current);

                if (closeModal && context.mounted) context.pop();
              },
              style: _buttonStyle,
              child: Text('⎼', style: TextStyle(fontSize: 21, color: charcoal)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(count.toString(), style: TextStyle(fontSize: 18)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextButton(
              onPressed: () {
                ref.read(basketProvider.notifier)
                    .changeCount(productId: productId, count: count + 1);
              },
              style: _buttonStyle,
              child: Text('+', style: TextStyle(fontSize: 21, color: charcoal)),
            ),
          ),
        ],
      ),
    );
  }
}