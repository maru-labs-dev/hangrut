import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/auth/di/auth_provider.dart';
import 'package:hangrut/auth/view/login_screen.dart';
import 'package:hangrut/common/view/root_tab.dart';
import 'package:hangrut/common/view/splash_screen.dart';
import 'package:hangrut/order/view/receipt_screen.dart';
import 'package:hangrut/restaurant/view/detail_screen.dart';
import 'package:material_ui/material_ui.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(loggedInProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (_, state) {
      final loggedIn = ref.read(loggedInProvider);
      final location = state.matchedLocation;

      if(location == '/splash') return null;
      if(!loggedIn && location != '/login') return '/login';
      if(loggedIn && location == '/login') return '/restaurant';
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        name: SplashScreen.routeName,
        builder: (_, _) => SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: LoginScreen.routeName,
        builder: (_, _) => LoginScreen(),
      ),
      GoRoute(
        path: '/restaurant',
        name: RootTab.routerName,
        builder: (_, state) {
          final tab = int.tryParse(state.uri.queryParameters['tab'] ?? '') ?? RootTabPage.restaurant.index;
          return RootTab(initialIndex: tab.clamp(0, 2).toInt(),);
        },
        routes: [
          GoRoute(
            path: '/detail/:rid',
            name: DetailScreen.routeName,
            builder: (_, state) {
              final rid = state.pathParameters['rid'];
              final thumbUrl = state.extra is String ? state.extra as String : null;

              if (rid == null || rid.isEmpty) {
                return const Scaffold(
                  body: Center(child: Text('가게 정보를 찾을 수 없어요')),
                );
              }
              return DetailScreen(rid: rid, thumbUrl: thumbUrl,);
            },
          ),
          GoRoute(
              path: '/receipt',
            name: ReceiptScreen.routerName,
            builder: (_, state) => ReceiptScreen()
          ),
        ]
      ),
    ],
  );
});
