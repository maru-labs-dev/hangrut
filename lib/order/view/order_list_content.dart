import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/order/domain/model/my_order.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ContentHeader extends StatelessWidget {

  const ContentHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(height: 1, thickness: 1, color: line),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '주문 내역',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text('지난 주문과 배달 내역을 확인할 수 있어요.'),
            ],
          ),
        ),
      ],
    );
  }
}

class ContentBody extends StatelessWidget {
  final List<GetOrderData> data;

  const ContentBody({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          Positioned(
            left: 8.5,
            top: 17,
            bottom: 0,
            child: Container(width: 1, color: line),
          ),
          Column(
            children: [
              for(final item in data)
                _ContentContainer(
                  createdAt: item.createdAt,
                  restaurantName: item.restaurant.name,
                  products: item.products,
                  totalPrice: item.totalPrice,
                )
            ],
          )
        ],
      ),
    );
  }
}

class _ContentContainer extends StatelessWidget {
  final String createdAt;
  final String restaurantName;
  final List<GetOrderProducts> products;
  final int totalPrice;

  const _ContentContainer({
    super.key,
    required this.createdAt,
    required this.restaurantName,
    required this.products,
    required this.totalPrice
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 15),
        Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: saffron,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '$createdAt / ${NumberFormat('#,###').format(totalPrice)}원',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            for (final item in products)
              _OrderContentCard(
                imageUrl: item.product.imgUrl,
                restaurantName: restaurantName,
                productName: item.product.name,
                productCount: item.count,
                price: item.product.price,
              )
          ],
        )

      ],
    );
  }
}

class _OrderContentCard extends StatelessWidget {
  final String imageUrl;
  final String restaurantName;
  final String productName;
  final int productCount;
  final int price;

  const _OrderContentCard({
    super.key,
    required this.imageUrl,
    required this.restaurantName,
    required this.productName,
    required this.productCount,
    required this.price
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 18,
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: line,
              shape: BoxShape.circle,
            ),
          ),
        ),
        const SizedBox(width: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,
            width: 100,
            height: 70,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                   restaurantName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: saffron,
                      ),
                    ),
                  ),
                  Text('배달 완료', style: TextStyle(color: saffron, fontWeight: FontWeight.w500),),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(productName),
                  Text('$productCount개'),
                ],
              ),
              Text('${NumberFormat('#,###').format(price)}원', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: const Divider(height: 1, thickness: 1, color: line,),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
