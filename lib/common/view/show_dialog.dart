import 'package:material_ui/material_ui.dart';

Future<bool?> showHangrutDialog({
  required BuildContext context,
  required String content,
  required String negativeText,
  required String positiveText,
}) async {
  return await showAdaptiveDialog<bool>(
    context: context,
    builder: (context) => AlertDialog.adaptive(
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(negativeText, style: TextStyle(color: Colors.red)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(positiveText, style: TextStyle(color: Colors.blue),),
        ),
      ],
    ),
  );
}
