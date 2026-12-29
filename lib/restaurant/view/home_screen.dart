import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/restaurant/di/restaurant_provider.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:hangrut/restaurant/view/detail_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

const tagItems = ['추천', '최신', '한식', '분식', '찌개•탕', '김밥•분식', '야식'];

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final scrollController = ScrollController();

  @override
  void initState() {
    scrollController.addListener(() {
      if (scrollController.offset >
          scrollController.position.maxScrollExtent - 300) {
        ref.read(restaurantProvider.notifier).fetchMore();
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final response = ref.watch(restaurantProvider);
    final isFetchMore = ref.watch(restaurantFetchMoreProvider);

    return response.when(
      data: (Restaurant data) {
        return CustomScrollView(
          controller: scrollController,
          slivers: [
            SliverToBoxAdapter(child: _Header()),
            SliverToBoxAdapter(child: _TagFilter()),
            SliverPadding(
              padding: EdgeInsetsGeometry.only(top: 14),
              sliver: _Content(data: data.data),
            ),
            if (isFetchMore) SliverToBoxAdapter(child: _IsLoading()),
          ],
        );
      },

      error: (Object error, StackTrace stackTrace) {
        print(error);
        print(stackTrace);

        return Center(child: Text('에러 $error'));
      },

      loading: () {
        final dummyData = List.generate(
          3,
          (index) => RestaurantData(
            id: 'id-$index',
            name: 'name',
            thumbUrl: 'https://example.com/placeholder',
            tags: ['tags', 'tags', 'tags'],
            priceRange: 'priceRange',
            ratings: 2.2,
            ratingsCount: 100,
            deliveryTime: 1000,
            deliveryFee: 1000,
          ),
        );

        return _Skeleton(dummyData: dummyData);
      },
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}

class _Header extends StatelessWidget {
  const _Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '한그릇',
                    style: TextStyle(
                      color: charcoal,
                      fontWeight: FontWeight.w700,
                      fontSize: 43,
                    ),
                  ),
                  Text('오늘 뭐 먹지?', style: TextStyle(fontSize: 18)),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: GestureDetector(
                  onTap: () {},
                  child: Icon(Icons.search, size: 38, color: charcoal),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, thickness: 1, color: saffron),
        ],
      ),
    );
  }
}

class _TagFilter extends StatefulWidget {
  const _TagFilter({super.key});

  @override
  State<_TagFilter> createState() => _TagFilterState();
}

class _TagFilterState extends State<_TagFilter> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
      child: SizedBox(
        height: 40,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (_, index) {
                  final selected = index == selectedIndex;

                  return GestureDetector(
                    onTap: () => setState(() => selectedIndex = index),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: selected ? saffron : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        tagItems[index],
                        style: TextStyle(
                          color: selected ? saffron : inkMuted,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (_, _) => SizedBox(width: 16),
                itemCount: tagItems.length,
              ),
            ),
            Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final List<RestaurantData> data;

  const _Content({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _StoreCard(data: data[index]),
        );
      }, childCount: data.length),
    );
  }
}

class _StoreCard extends StatelessWidget {
  final RestaurantData data;

  const _StoreCard({super.key, required this.data});

  static const _contentBase = TextStyle(
    color: Colors.white,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 420,
          width: double.infinity,
          child: GestureDetector(
            onTap: () => context.pushNamed(
              DetailScreen.routeName,
              pathParameters: {'rid': data.id},
              extra: data.thumbUrl,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: data.id,
                  child: Skeleton.replace(
                    child: Image.network(data.thumbUrl, fit: BoxFit.cover),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.55, 1.0],
                      colors: [Colors.transparent, Colors.black54],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, bottom: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        data.name,
                        style: _contentBase.copyWith(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        spacing: 12,
                        children: [
                          _IconText(
                            icon: Icons.star,
                            label: data.ratings.toString(),
                            style: _contentBase,
                          ),
                          _IconText(
                            icon: Icons.watch_later_outlined,
                            label: '${data.deliveryTime}분',
                            style: _contentBase,
                          ),
                          _IconText(
                            icon: Icons.delivery_dining,
                            label: data.deliveryFee == 0
                                ? '무료'
                                : '${NumberFormat('#,###').format(data.deliveryFee)}원',
                            style: _contentBase,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        spacing: 8,
                        children: data.tags
                            .map(
                              (tag) =>
                                  _HashTag(hashTag: tag, style: _contentBase),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        data.tags.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.only(top: 24, left: 24, bottom: 14),
                child: Row(
                  spacing: 12,
                  children: data.tags
                      .map((tag) => _SubHashTag(tag: tag))
                      .toList(),
                ),
              )
            : Container(),
      ],
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String label;
  final TextStyle style;

  const _IconText({
    super.key,
    required this.icon,
    required this.label,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      children: [
        Icon(icon, color: saffron),
        Text(label, style: style),
      ],
    );
  }
}

class _HashTag extends StatelessWidget {
  final String hashTag;
  final TextStyle style;

  const _HashTag({super.key, required this.hashTag, required this.style});

  @override
  Widget build(BuildContext context) {
    return Text('#$hashTag', style: style);
  }
}

class _SubHashTag extends StatelessWidget {
  final String tag;

  const _SubHashTag({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: BoxBorder.all(width: 1, color: saffron),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          '# $tag',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: saffron,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

class _IsLoading extends StatelessWidget {
  const _IsLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 16),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _Skeleton extends StatelessWidget {
  final List<RestaurantData> dummyData;

  const _Skeleton({super.key, required this.dummyData});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _Header()),
        SliverToBoxAdapter(child: _TagFilter()),
        SliverPadding(
          padding: EdgeInsetsGeometry.only(top: 14),
          sliver: Skeletonizer.sliver(
            effect: skeletonEffect,
            child: _Content(data: dummyData),
          ),
        ),
      ],
    );
  }
}
