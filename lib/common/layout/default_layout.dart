import 'package:material_ui/material_ui.dart';

class DefaultLayout extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;

  const DefaultLayout({
    super.key,
    required this.body,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        body: SizedBox.expand(
          child: DecoratedBox(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('asset/img/paper_texture.jpg'),
                fit: BoxFit.cover,
                repeat: ImageRepeat.repeat,
              ),
            ),
            child: SafeArea(child: body),
          ),
        ),
        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}
