import 'package:material_ui/material_ui.dart';

Widget gameButton(String text, VoidCallback onPressed) {
  return ElevatedButton(onPressed: onPressed, child: Text(text));
}
