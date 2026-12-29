import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/auth/di/auth_provider.dart';
import 'package:hangrut/auth/view/login_screen.dart';
import 'package:hangrut/common/layout/default_layout.dart';
import 'package:hangrut/common/view/root_tab.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends ConsumerStatefulWidget {
  static String get routeName => 'splash';

  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future(() async {
      await ref.read(loginProvider.notifier).inTokenRead();

      final response = ref.read(loginProvider);

      if (!mounted) return;
      if (!response.hasError && response.value != null) {
        context.goNamed(RootTab.routerName);
      } else {
        context.goNamed(LoginScreen.routeName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultLayout(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '한그릇',
              style: TextStyle(
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w900,
                color: Color(0xFF1A1C19),
                fontSize: 120,
              ),
            ),
            Text(
              '오늘 뭐 먹지?',
              style: TextStyle(fontSize: 32, color: Color(0xFF5C635A)),
            ),
          ],
        ),
      ),
    );
  }
}