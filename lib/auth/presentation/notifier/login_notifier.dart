import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/auth/di/auth_provider.dart';
import 'package:hangrut/auth/domain/model/token_pair.dart';
import 'package:hangrut/order/data/di/order_provider.dart';
import 'package:hangrut/user/di/user_provider.dart';

class LoginNotifier extends AsyncNotifier<TokenPair?> {

  @override
  FutureOr<TokenPair?> build() => null;

  Future<void> login({
    required String username,
    required String password
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(
        () => ref.read(loginUseCaseProvider).login(username: username, password: password)
    );

    if (!state.hasError && state.value != null) {
      ref.read(loggedInProvider.notifier).state = true;
    }
  }

  Future<void> logout() async {
    await ref.read(loginUseCaseProvider).logout();

    ref.invalidate(userProvider);
    ref.invalidate(basketProvider);
    ref.invalidate(orderGetProvider);

    ref.read(loggedInProvider.notifier).state = false;
    state = AsyncData(null);
  }

  Future<void> inTokenRead() async {
    final token = await ref.read(loginUseCaseProvider).read();

    if (token == null) {
      ref.read(loggedInProvider.notifier).state = false;
      state = AsyncData(null);
    } else {
      ref.read(loggedInProvider.notifier).state = true;
      state = AsyncData(token);
    }
  }
}