import 'package:material_ui/material_ui.dart';

import '../data/chats.dart';
import '../theme.dart';
import 'dash_avatar.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.image,
    required this.animation,
  });

  final Message message;
  final String image;

  /// Runs from 0 to 1 once, when the message arrives.
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    const round = Radius.circular(14);
    final row = [
      DashAvatar(image),
      const SizedBox(width: 10),
      Flexible(
        child: Column(
          crossAxisAlignment: mine
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: mine ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: round,
                  topRight: round,
                  bottomLeft: mine ? round : Radius.zero,
                  bottomRight: mine ? Radius.zero : round,
                ),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: mine ? Colors.white : AppColors.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(3),
              child: Text(
                TimeOfDay.fromDateTime(message.time).format(context),
                style: const TextStyle(color: AppColors.ink, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    ];

    // SizeTransition makes room for the message, so the older ones slide up
    // instead of jumping.
    return SizeTransition(
      sizeFactor: CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      ),
      child: FadeTransition(
        opacity: animation,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: mine
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: mine ? row.reversed.toList() : row,
          ),
        ),
      ),
    );
  }
}
