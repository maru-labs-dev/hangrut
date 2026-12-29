import 'package:material_ui/material_ui.dart';

class EmptyContent extends StatelessWidget {
  const EmptyContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('asset/img/empty_bowl.png', width: 320),
          Text('아직 시킨 한 그릇이 없어요',
            style: TextStyle(
                fontSize: 21,
                fontFamily: 'NanumMyeongjo',
                fontWeight: FontWeight.w700
            ),
          )
        ],
      ),
    );
  }
}