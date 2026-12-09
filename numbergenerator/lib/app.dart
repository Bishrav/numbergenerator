import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/screens/numgenerator.dart';

class Myapp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGenerator(),
    );
  }
}
