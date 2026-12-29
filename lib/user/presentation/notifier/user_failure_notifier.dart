import 'package:flutter_riverpod/flutter_riverpod.dart';

class BasketSaveFailureNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void notifierFailure() {
    state++;
  }
}