import 'package:material_ui/material_ui.dart';

import 'screens/input_screen.dart';

void main() {
  runApp(const UserDataApp());
}

class UserDataApp extends StatelessWidget {
  const UserDataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Data',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const InputScreen(),
    );
  }
}
