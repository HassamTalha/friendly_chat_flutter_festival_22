import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'theme.dart';

void main() => runApp(const FriendlyChatApp());

class FriendlyChatApp extends StatelessWidget {
  const FriendlyChatApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Friendly Chat',
    theme: buildTheme(),
    home: const HomeScreen(),
  );
}
