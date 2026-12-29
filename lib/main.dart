import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hangrut/common/router/router.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ko_KR');

  runApp(
    ProviderScope(
      child: const _App(),
    ),
  );
}

class _App extends ConsumerWidget {
  const _App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    ref.listen(basketSaveFailureProvider, (prev, next) {
      if (prev != null && next > prev) {
        scaffoldMessengerKey.currentState?.showSnackBar(
          const SnackBar(content: Text('통신실패'))
        );
      }
    });

    return ScreenUtilInit(
      designSize: const Size(360, 640),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) {
        return MaterialApp.router(
          scaffoldMessengerKey: scaffoldMessengerKey,
          routerConfig: router,
          theme: ThemeData(fontFamily: "NotoSans"),
        );
      },
    );
  }
}
