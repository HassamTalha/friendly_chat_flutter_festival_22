import 'package:material_ui/material_ui.dart';

import '../data/chats.dart';
import '../theme.dart';
import 'dash_avatar.dart';

class ChatTile extends StatelessWidget {
  const ChatTile({super.key, required this.chat, required this.onTap});

  final Chat chat;
  final VoidCallback onTap;

  static const _shape = BorderRadius.horizontal(right: Radius.circular(20));

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20, top: 15),
      child: Material(
        color: chat.isNew ? AppColors.highlight : Colors.white,
        elevation: 3,
        shadowColor: AppColors.ink,
        borderRadius: _shape,
        child: ListTile(
          onTap: onTap,
          shape: const RoundedRectangleBorder(borderRadius: _shape),
          textColor: AppColors.ink,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 6,
          ),
          leading: DashAvatar(chat.image, fly: true),
          title: Text(
            chat.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            chat.last.text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                TimeOfDay.fromDateTime(chat.last.time).format(context),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (chat.isNew) const _NewBadge(),
            ],
          ),
        ),
      ),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 4),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
    decoration: const ShapeDecoration(
      color: AppColors.alert,
      shape: StadiumBorder(),
    ),
    child: const Text(
      'New',
      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    ),
  );
}
