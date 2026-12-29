import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/common/layout/default_layout.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/common/utils/data.dart';
import 'package:hangrut/menu/view/cart_modal.dart';
import 'package:hangrut/menu/view/menu_item.dart';
import 'package:hangrut/restaurant/di/restaurant_provider.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DetailScreen extends ConsumerWidget {
  static String get routeName => 'detail';

  final String rid;
  final String? thumbUrl;

  const DetailScreen({super.key, required this.rid, required this.thumbUrl});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final infoProvider = ref.watch(restaurantInfoProvider(rid));
    final cartProvider = ref.watch(basketProvider);

    final hasCartItem = cartProvider.value?.isNotEmpty ?? false;
    final menuBottomPadding = hasCartItem ? 55.0 : 0.0;

    return infoProvider.when(
      data: (RestaurantInfo data) {
        return DefaultLayout(
          body: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: _Header(
                      rid: rid,
                      imagePath: thumbUrl ?? data.thumbUrl,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _ShopInfo(
                      shopName: data.name,
                      ratings: data.ratings,
                      ratingsCount: data.ratingsCount,
                      deliveryTime: data.deliveryTime,
                      minPrice: minPrice(data.product)
                    ),
                  ),
                  SliverToBoxAdapter(child: _MenuHeader()),
                  SliverPadding(
                    padding: EdgeInsetsGeometry.fromLTRB(
                      12.w,
                      12.w,
                      12.w,
                      menuBottomPadding.w,
                    ),
                    sliver: _MenuContent(
                      products: data.product,
                      deliveryFee: data.deliveryFee,
                    ),
                  ),
                ],
              ),
              if (hasCartItem)
                const Align(
                  alignment: Alignment.bottomCenter,
                  child: _CartButton(),
                ),
            ],
          ),
        );
      },
      error: (Object error, StackTrace stackTrace) =>
          DefaultLayout(body: Center(child: Text('에러 $error'))),
      loading: () {
        if (thumbUrl == null) {
          return DefaultLayout(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final dummyData = RestaurantInfo(
          id: 'id',
          name: 'name',
          thumbUrl: thumbUrl!,
          tags: ['tags', 'targs', 'tags'],
          priceRange: 'priceRange',
          ratings: 2.2,
          ratingsCount: 100,
          deliveryTime: 100,
          deliveryFee: 100,
          detail: 'detail',
          product: List.filled(
              4,
              Product(
                  id: 'id',
                  name: 'name',
                  detail: 'detail',
                  imgUrl: thumbUrl!,
                  price: 2000
              )
          ),
        );

        return _Skeleton(rid: rid, thumbUrl: thumbUrl!, data: dummyData);
      },
    );
  }
}

class _Header extends StatelessWidget {
  final String rid;
  final String imagePath;

  const _Header({super.key, required this.rid, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 12,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ShaderMask(
            shaderCallback: (rect) {
              return const LinearGradient(
                colors: [Colors.white, Colors.white, Colors.transparent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.55, 1.0],
              ).createShader(rect);
            },
            child: Hero(
              tag: rid,
              child: Image.network(imagePath, fit: BoxFit.cover),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.black.withValues(alpha: 0),
                ],
                stops: const [0.0, 0.35],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12, left: 12, right: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: Icon(Icons.arrow_back, color: Colors.white, size: 32),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShopInfo extends StatelessWidget {
  final String shopName;
  final double ratings;
  final int ratingsCount;
  final int deliveryTime;
  final int minPrice;

  const _ShopInfo({
    super.key,
    required this.shopName,
    required this.ratings,
    required this.ratingsCount,
    required this.deliveryTime,
    required this.minPrice
  });

  static const _shopInfoTextStyle = TextStyle(fontSize: 16);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            shopName,
            style: TextStyle(
              fontFamily: 'NanumMyeongjo',
              fontSize: 42.sp,
              fontWeight: FontWeight.w900,
            ),
          ),
          Row(
            spacing: 5,
            children: [
              Icon(Icons.star, color: saffron, size: 24.w,),
              Text(
                ratings.toString(),
                style: _shopInfoTextStyle.copyWith(fontWeight: FontWeight.w500),
              ),
              Text(' • ($ratingsCount) • ', style: _shopInfoTextStyle),
              Text('리뷰 $ratingsCount', style: _shopInfoTextStyle),
            ],
          ),
          SizedBox(height: 12.w),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                _InfoChip(
                  icon: Icons.delivery_dining_outlined,
                  label: '$deliveryTime 분',
                ),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w),
                  child: Text('|'),
                ),
                _InfoChip(
                  icon: Icons.monetization_on_outlined,
                  label: '주문금액 ₩${NumberFormat('#,###').format(minPrice)}~',
                ),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w),
                  child: Text('|'),
                ),
                _InfoChip(icon: Icons.timelapse, label: '영업 11:00 - 21:00'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Divider(height: 1, thickness: 1, color: line),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16.w),
        SizedBox(width: 4.w),
        Text(label, style: TextStyle(fontSize: 13.sp)),
      ],
    );
  }
}

class _MenuHeader extends StatelessWidget {
  const _MenuHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.fromLTRB(14, 10, 0, 0),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: saffron, width: 2)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Text(
                '메뉴',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuContent extends StatelessWidget {
  final List<Product> products;
  final int deliveryFee;

  const _MenuContent({
    super.key,
    required this.products,
    required this.deliveryFee,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemBuilder: (_, index) =>
          MenuItem(product: products[index], deliveryFee: deliveryFee),
      separatorBuilder: (_, _) => Divider(thickness: 1, color: line, height: 1),
      itemCount: products.length,
    );
  }
}

class _CartButton extends ConsumerWidget {
  const _CartButton({super.key});

  static final _orderButtonTextStyle = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(basketProvider).value ?? [];

    return Padding(
      padding: EdgeInsets.fromLTRB(8.w, 0, 8.w, 8.w),
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: 56.w,
        child: FilledButton(
          onPressed: () => showModalBottomSheet(
            context: context,
            builder: (_) => CartModel(),
            isScrollControlled: true,
            useSafeArea: true
          ),
          style: FilledButton.styleFrom(
            shadowColor: Colors.black,
            elevation: 7.0,
            foregroundColor: Colors.white,
            backgroundColor: saffron,
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.w),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12.w),
            child: Row(
              children: [
                SizedBox(width: 16.w),
                Icon(Icons.shopping_bag_outlined, size: 32.sp),
                SizedBox(width: 24.w),
                Text('${totalCount(items)}개', style: _orderButtonTextStyle),
                SizedBox(width: 6.w),
                Text('•', style: _orderButtonTextStyle),
                SizedBox(width: 6.w),
                Text(
                  '₩ ${NumberFormat('#,###').format(totalPrice(items))}',
                  style: _orderButtonTextStyle,
                ),
                SizedBox(width: 6.w),
                Text('•', style: _orderButtonTextStyle),
                SizedBox(width: 6.w),
                Text('담은메뉴', style: _orderButtonTextStyle),
                SizedBox(width: 12.w),
                const Spacer(),
                VerticalDivider(width: 1, thickness: 1, color: Colors.white),
                SizedBox(width: 12.w),
                Icon(Icons.arrow_forward_ios),
                SizedBox(width: 16.w),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  final String rid;
  final String thumbUrl;
  final RestaurantInfo data;

  const _Skeleton({
    super.key,
    required this.rid,
    required this.thumbUrl,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultLayout(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _Header(rid: rid, imagePath: thumbUrl),
              ),
              SliverToBoxAdapter(
                child: Skeletonizer(
                  effect: skeletonEffect,
                  child: _ShopInfo(
                    shopName: data.name,
                    ratings: data.ratings,
                    ratingsCount: data.ratingsCount,
                    deliveryTime: data.deliveryTime,
                    minPrice: minPrice(data.product),
                  ),
                ),
              ),
              SliverToBoxAdapter(child: Skeletonizer(effect: skeletonEffect, child: _MenuHeader())),
              SliverPadding(
                padding: EdgeInsetsGeometry.fromLTRB(12, 12, 12, 0),
                sliver: Skeletonizer.sliver(
                  effect: skeletonEffect,
                  child: _MenuContent(
                    products: data.product,
                    deliveryFee: data.deliveryFee,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}