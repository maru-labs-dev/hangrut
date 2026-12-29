import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MenuItem extends ConsumerWidget {
  final Product product;
  final int deliveryFee;

  const MenuItem({super.key, required this.product, required this.deliveryFee});

  static final _menuItemTextStyle = TextStyle(fontSize: 18.sp);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.w),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.w),
            child: Skeleton.replace(
              child: Image.network(product.imgUrl, width: 80.w, height: 60.w),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              product.name,
              style: _menuItemTextStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '₩ ${NumberFormat('#,###').format(product.price)}',
            style: _menuItemTextStyle,
          ),
          SizedBox(width: 12.w),
          IconButton.filled(
            onPressed: () async {
              final success = await ref
                  .read(basketProvider.notifier)
                  .addToBasket(product: product, deliveryFee: deliveryFee);

              if (!success && context.mounted) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('통신 실패')));
              }
            },
            icon: Icon(Icons.add),
            style: IconButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: saffron,
            ),
          ),
        ],
      ),
    );
  }
}
