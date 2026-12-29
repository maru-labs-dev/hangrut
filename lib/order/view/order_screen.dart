import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/order/data/di/order_provider.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:hangrut/order/view/empty_content.dart';
import 'package:hangrut/order/view/order_list_content.dart';
import 'package:material_ui/material_ui.dart';

class OrderScreen extends ConsumerStatefulWidget {
  const OrderScreen({super.key});

  @override
  ConsumerState<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends ConsumerState<OrderScreen> {
  late final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (scrollController.offset >
          scrollController.position.maxScrollExtent - 300) {
        ref.read(orderGetProvider.notifier).getOrderFetchMore();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final response = ref.watch(orderGetProvider);
    final isFetchMore = ref.watch(orderFetchMoreProvider);

    return response.when(
      data: (GetOrder response) {
        return Column(
          children: [
            _Header(),
            response.data.isEmpty
                ? EmptyContent()
                : Expanded(
                    child: CustomScrollView(
                      controller: scrollController,
                      slivers: [
                        SliverToBoxAdapter(child: ContentHeader()),
                        SliverToBoxAdapter(
                          child: ContentBody(data: response.data),
                        ),
                        if (isFetchMore)
                          SliverToBoxAdapter(child: _isLoading()),
                      ],
                    ),
                  ),
          ],
        );
      },
      error: (Object error, StackTrace stackTrace) {
        print('err $stackTrace');

        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('에러')));
        }
        return Center(child: Text('에러 $error'));
      },
      loading: () => Center(child: CircularProgressIndicator()),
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
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        children: [
          Text(
            '한그릇',
            style: TextStyle(
              fontFamily: 'NanumMyeongjo',
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_outlined, size: 34),
          ),
        ],
      ),
    );
  }
}

class _isLoading extends StatelessWidget {
  const _isLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 16),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}
