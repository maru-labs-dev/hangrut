import 'package:hangrut/common/layout/default_layout.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/restaurant/view/home_screen.dart';
import 'package:hangrut/order/view/order_screen.dart';
import 'package:hangrut/auth/view/user_screen.dart';
import 'package:material_ui/material_ui.dart';

enum RootTabPage {
  restaurant,
  order,
  me
}

class RootTab extends StatefulWidget {
  static String get routerName => 'restaurant';

  final int initialIndex;

  const RootTab({super.key, this.initialIndex = 1});

  @override
  State<RootTab> createState() => _RootTabState();
}

class _RootTabState extends State<RootTab> with TickerProviderStateMixin {
  late final TabController controller;

  int index = RootTabPage.order.index;

  @override
  void initState() {
    super.initState();

    controller = TabController(
        length: RootTabPage.values.length,
        vsync: this,
        initialIndex: widget.initialIndex
    );
    index = widget.initialIndex;

    controller.addListener(tabListener);
  }

  @override
    void didUpdateWidget(covariant RootTab oldWidget) {
      super.didUpdateWidget(oldWidget);
      if (oldWidget.initialIndex != widget.initialIndex) controller.animateTo(widget.initialIndex);
    }

  void tabListener() {
    setState(() => index = controller.index);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultLayout(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) => controller.animateTo(index),
        selectedItemColor: saffron,
        unselectedItemColor: inkMuted,
        currentIndex: index,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.looks, size: 34,), label: '둘러보기',),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long, size: 34,), label: '주문'),
          BottomNavigationBarItem(icon: Icon(Icons.man, size: 34,), label: '나'),
        ],
      ),
      body: TabBarView(
        controller: controller,
        children: [HomeScreen(), OrderScreen(), UserScreen()],
      ),
    );
  }

  @override
  void dispose() {
    controller.removeListener(tabListener);
    controller.dispose();

    super.dispose();
  }
}
