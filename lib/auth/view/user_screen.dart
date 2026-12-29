import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/auth/di/auth_provider.dart';
import 'package:hangrut/auth/view/login_screen.dart';
import 'package:hangrut/channel/channel_tutorial_button.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/common/view/show_dialog.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:hangrut/user/domain/model/user_me.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        _Title(),
        _Info(),
        Expanded(child: _Logout()),
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '한그릇',
          style: TextStyle(
            fontSize: 48,
            fontFamily: 'NanumMyeongjo',
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          '따뜻한 한 그릇, 마음이 통하는 순간',
          style: TextStyle(
            fontFamily: 'NanumMyeongjo',
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _Info extends ConsumerWidget {
  const _Info({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final response = ref.watch(userProvider);

    return response.when(
      data: (UserMe data) {
        return Column(
          children: [
            ClipOval(
              child: Skeleton.replace(
                child: Image.network(
                  data.imageUrl,
                  width: 280,
                  height: 280,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '한그릇',
              style: TextStyle(fontSize: 42, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Text(data.username, style: TextStyle(fontSize: 16)),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsetsGeometry.symmetric(horizontal: 32),
              child: Divider(height: 1, thickness: 2, color: line),
            ),
          ],
        );
      },
      error: (Object error, StackTrace stackTrace) =>
          const Center(child: Text('정보를 불러오는데 실패')),
      loading: () => _Skeleton(),
    );
  }
}

class _Logout extends ConsumerWidget {
  const _Logout({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () async {
        final logoutState = await showHangrutDialog(
          context: context,
          content: '로그아웃을 하시겠습니까?',
          negativeText: '취소',
          positiveText: '로그아웃',
        );

        if (logoutState == true) {
          await ref.read(loginProvider.notifier).logout();
          if (!context.mounted) return;
          context.goNamed(LoginScreen.routeName);
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.logout_rounded, size: 42, color: saffron),
          const SizedBox(width: 6),
          Text(
            '로그아웃',
            style: TextStyle(
              fontSize: 18,
              fontFamily: 'NanumMyeongjo',
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      effect: skeletonEffect,
      child: Column(
        children: [
          ClipOval(
            child: Skeleton.replace(
              width: 280,
              height: 280,
              child: Image.network(
                'https://example.com/placeholder',
                width: 280,
                height: 280,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '한그릇',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Text('mymail@gmail.com', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsetsGeometry.symmetric(horizontal: 32),
            child: Divider(height: 1, thickness: 2, color: line),
          ),
        ],
      ),
    );
  }
}
