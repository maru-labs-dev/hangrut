import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangrut/user/di/user_provider.dart';
import 'package:hangrut/user/domain/model/user_me.dart';

class UserNotifier extends AsyncNotifier<UserMe> {
  @override
  FutureOr<UserMe> build() => ref.watch(userUseCaseProvider).getUserMe();
}
