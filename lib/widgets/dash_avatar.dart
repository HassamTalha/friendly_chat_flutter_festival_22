import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class DashAvatar extends StatelessWidget {
  const DashAvatar(this.image, {super.key, this.fly = false});

  final String image;

  /// Whether the picture flies to its place on the next screen.
  ///
  /// Flutter finds the two ends of the flight by their tag. A tag may appear
  /// only once on each screen, so the pictures next to the messages stay put.
  final bool fly;

  @override
  Widget build(BuildContext context) {
    final avatar = CircleAvatar(
      backgroundColor: AppColors.avatar,
      child: Image.asset(image, excludeFromSemantics: true),
    );
    return fly ? Hero(tag: image, child: avatar) : avatar;
  }
}
