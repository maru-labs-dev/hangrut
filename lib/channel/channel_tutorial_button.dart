import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class ChannelTutorialButton extends StatefulWidget {
  static String get routerName => 'channel';

  const new({super.key});

  @override
  State<ChannelTutorialButton> createState() => _ChannelTutorialButtonState();
}

class _ChannelTutorialButtonState extends State<ChannelTutorialButton> {
  static const channel = MethodChannel('hangrut/tutorial');
  String message = '아직 호출 전';

  Future<void> ping() async {
    try {
      final result = await channel.invokeMethod<String>('ping');
      setState(() => message = result ?? '빈 응답');
    } on PlatformException catch(e) {
      setState(() => message = '실패 ${e.message}');
    }
  }

  Future<void> echoAmount() async {
    try {
      final result = await channel.invokeMethod<String>('echoAmount', {
        'amount': 12000,
        'orderName': '한그릇 주문'
      });
      setState(() => message = result ?? '빈 응답');
    } on PlatformException catch(e) {
      setState(() => message = '실패 ${e.message}');
    }
  }

  Future<void> openPayment() async {
    try {
      final result = await channel.invokeMethod<String>('openPayment', {
        'amount': 12000,
        'orderName': '한그릇 주문'
      });

      setState(() => message = result ?? '빈 응답');
    } on PlatformException catch(e) {
        setState(() => message = '실패 ${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(message),
        TextButton(onPressed: ping, child: const Text('네이티브 ping')),
        TextButton(onPressed: echoAmount, child: const Text('금액보내기')),
        TextButton(onPressed: openPayment, child: const Text('결제화면 열기')),
      ],
    );
  }
}