import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const primary = Color(0xFF0067BC);
  static const paper = Color(0xFFD1FFFF);
  static const highlight = Color(0xFF90EFF9);
  static const avatar = Color(0xFFE6E6E6);
  static const ink = Color(0xFF455A64);
  static const alert = Color(0xFFD32F2F);
}

ThemeData buildTheme() => ThemeData(
  fontFamily: 'Quicksand',
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
  ),
  scaffoldBackgroundColor: AppColors.primary,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    centerTitle: false,
    titleTextStyle: TextStyle(
      fontFamily: 'Quicksand',
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),
);

/// The light sheet with round corners that every screen sits on.
class Sheet extends StatelessWidget {
  const Sheet({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
    child: Material(
      color: AppColors.paper,
      child: SafeArea(top: false, child: child),
    ),
  );
}
