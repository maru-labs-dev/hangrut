import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hangrut/auth/di/auth_provider.dart';
import 'package:hangrut/common/layout/default_layout.dart';
import 'package:hangrut/common/utils/colors.dart';
import 'package:hangrut/common/view/root_tab.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends ConsumerWidget {
  static String get routeName => 'login';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultLayout(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 42),
            const _Header(),
            const SizedBox(height: 42),
            _Content(),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          '한그릇',
          style: TextStyle(
            fontSize: 110,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w900,
          ),
        ),
        Text('따뜻한 한 그릇, 일상의 작은 행복', style: TextStyle(fontSize: 20)),
      ],
    );
  }
}

class _Content extends ConsumerStatefulWidget {
  const _Content({super.key});

  @override
  ConsumerState<_Content> createState() => _ContentState();
}

class _ContentState extends ConsumerState<_Content> {
  late final emailController = TextEditingController();
  late final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(loginProvider).isLoading;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _LoginTextFormField(
            controller: emailController,
            hint: '이메일',
            icon: Icon(Icons.supervised_user_circle),
          ),
          const SizedBox(height: 16),
          _LoginTextFormField(
            controller: passwordController,
            hint: '비밀번호',
            icon: Icon(Icons.lock),
            obscure: true,
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: isLoading
                ? null
                : () async {
                    await ref
                        .read(loginProvider.notifier)
                        .login(
                          username: emailController.text,
                          password: passwordController.text,
                        );

                    final response = ref.read(loginProvider);

                    if (!context.mounted) return;

                    if (!response.hasError && response.value != null) {
                      context.goNamed(RootTab.routerName);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('로그인 실패'))
                      );
                    }
                  },
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              backgroundColor: saffron,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text(
                      '들어가기',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }
}

class _LoginTextFormField extends StatelessWidget {
  final String hint;
  final Icon icon;
  final bool obscure;
  final TextEditingController controller;

  const _LoginTextFormField({
    required this.hint,
    required this.icon,
    this.obscure = false,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: saffron,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: inkMuted),
        fillColor: surface,
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: line),
        ),
        prefixIcon: icon,
      ),
      obscureText: obscure,
      autofocus: false,
      style: const TextStyle(color: charcoal),
    );
  }
}
