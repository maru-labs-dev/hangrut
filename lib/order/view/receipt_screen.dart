import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/common/custom/dot_line.dart';
import 'package:hangrut/common/layout/default_layout.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/common/view/root_tab.dart';
import 'package:hangrut/order/data/di/order_provider.dart';
import 'package:hangrut/order/domain/model/order_response.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ReceiptScreen extends StatelessWidget {
  static String get routerName => 'receipt';

  const ReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultLayout(
      body: Column(
        children: [
          _Header(),
          Expanded(flex: 3, child: AspectRatio(aspectRatio: 1080 / 1376, child: Center(child: _Content()))),
          _BackButton(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8.w),
      child: Column(
        children: [
          Image.asset('asset/img/logo_bowl_icon.png', width: 60.w, height: 60.w),
          SizedBox(height: 6.w),
          Text(
            '한그릇',
            style: TextStyle(
              fontSize: 23.sp,
              color: receiptHeader,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text('한 그릇의 마음, 제대로', style: TextStyle(color: inkMuted)),
        ],
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('asset/img/receipt_background.png', fit: BoxFit.fill),
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.fromLTRB(0, 28.w, 0, 48.w),
            child: CustomScrollView(
              slivers: [SliverToBoxAdapter(child: _ReceiptContainer())],
            ),
          ),
        ),
      ],
    );
  }
}

class _ReceiptContainer extends ConsumerWidget {
  const _ReceiptContainer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderData = ref.watch(orderPostProvider);

    return orderData.when(
      data: (OrderResponse? data) {
        if (data == null) return Center(child: Text('주문 정보 없음'));

        return Padding(
          padding: EdgeInsetsGeometry.fromLTRB(46.w, 0, 52.w, 0),
          child: Column(
            children: [
              _ReceiptHeader(name: data.restaurant.name),
              _ReceiptContent(
                products: data.products,
                totalPrice: data.totalPrice,
                createdAt: data.createdAt,
              ),
            ],
          ),
        );
      },
      error: (err, stackTrace) => Center(child: Text('주문 내역 불러오기 실패')),
      loading: () => Center(child: CircularProgressIndicator()),
    );
  }
}

class _ReceiptHeader extends StatelessWidget {
  final String name;

  const _ReceiptHeader({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 12.w),
        Image.asset('asset/img/receipt_bowl_rays.png', width: 120.w, height: 40.w),
        SizedBox(height: 8.w),
        Text('주문이 완료되었어요!'),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.w),
          child: const Divider(height: 1, thickness: 1, color: inkMuted),
        ),
        Text(
          name,
          style: TextStyle(
            fontFamily: 'NanumMyeongjo',
            fontWeight: FontWeight.w700,
            fontSize: 30.sp,
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -8),
          child: Image.asset(
            'asset/img/receipt_stamp.png',
            width: 34.w,
            height: 34.w,
          ),
        ),
        const Divider(height: 1, thickness: 1, color: inkMuted),
      ],
    );
  }
}

class _ReceiptContent extends StatelessWidget {
  final List<OrderProducts> products;
  final int totalPrice;
  final String createdAt;

  const new({
    super.key,
    required this.products,
    required this.totalPrice,
    required this.createdAt,
  });

  static final _contentStyle = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 8.w, bottom: 4.w),
          child: Text('주문 메뉴'),
        ),

        for (final item in products)
          _ReceiptMenuItem(
            style: _contentStyle,
            name: item.product.name,
            count: item.count,
          ),

        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.w),
          child: const DottedDivider(),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('총 결제 금액', style: _contentStyle),
            Text(
              '${NumberFormat('#,###').format(totalPrice)}원',
              style: _contentStyle,
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.w),
          child: const DottedDivider(),
        ),
        Text('주문 일시'),
        Text(createdAt, style: _contentStyle),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 32.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '한그릇을 찾아주셔서 감사합니다.\n맛있는 한 끼 되세요!',
                textAlign: TextAlign.center,
              ),
              Image.asset(
                'asset/img/receipt_bowl_small.png',
                width: 120.w,
                height: 24.w,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReceiptMenuItem extends StatelessWidget {
  final TextStyle style;
  final String name;
  final int count;

  const _ReceiptMenuItem({
    super.key,
    required this.style,
    required this.name,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: style),
        Text('$count개', style: style),
      ],
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: FilledButton(
              onPressed: () => context.goNamed(
                RootTab.routerName,
                queryParameters: {'tab': RootTabPage.order.index.toString()},
              ),
              style: FilledButton.styleFrom(
                padding: EdgeInsets.zero,
                backgroundColor: saffron,
                foregroundColor: Colors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.w),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 14.w),
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: [
                    Center(
                      child: Text(
                        '주문 내역 보기',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 22.sp,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: 21.w),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Icon(Icons.arrow_forward_ios, size: 22.sp),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 21.w),
          Image.asset('asset/img/leaf_sprig.png', width: 72.w, height: 32.w),
          SizedBox(height: 12.w),
          Text(
            '오늘도, 한 그릇의 행복을.',
            textAlign: TextAlign.center,
            style: TextStyle(color: inkMuted),
          ),
        ],
      ),
    );
  }
}
