import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../data/chats.dart';
import '../theme.dart';
import '../widgets/dash_avatar.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.chat});

  final Chat chat;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

/// Every message has its own AnimationController, so this state needs
/// TickerProviderStateMixin. With one controller for the whole life of the
/// state, SingleTickerProviderStateMixin is the lighter choice.
class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final _text = TextEditingController();
  final _focus = FocusNode();
  final _animations = <Message, AnimationController>{};
  Timer? _reply;

  Chat get _chat => widget.chat;

  @override
  void initState() {
    super.initState();
    for (final message in _chat.messages) {
      _animate(message);
    }
  }

  /// Dart cleans up memory by itself, but it cannot know that a controller
  /// still ticks or a timer still waits. Whoever starts them, stops them.
  @override
  void dispose() {
    _reply?.cancel();
    for (final animation in _animations.values) {
      animation.dispose();
    }
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _animate(Message message) {
    _animations[message] = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..forward();
  }

  void _add(String text, {required bool isMine}) {
    final message = Message(text, time: DateTime.now(), isMine: isMine);
    _animate(message);
    setState(() => _chat.messages.add(message));
  }

  void _send() {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    _text.clear();
    // Keep the keyboard open for the next message.
    _focus.requestFocus();
    _add(text, isMine: true);

    _reply?.cancel();
    setState(() {
      _reply = Timer(const Duration(milliseconds: 1500), () {
        _reply = null;
        final sent = _chat.messages.where((message) => message.isMine).length;
        _add(_chat.replies[(sent - 1) % _chat.replies.length], isMine: false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final messages = _chat.messages.reversed.toList();
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            DashAvatar(_chat.image, fly: true),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_chat.name, style: const TextStyle(fontSize: 16)),
                  Text(
                    _reply == null ? 'Online' : 'Typing...',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Sheet(
        child: Column(
          children: [
            Expanded(
              // Reversed, so that the newest message is always in view.
              child: ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(12),
                itemCount: messages.length,
                itemBuilder: (_, index) => MessageBubble(
                  message: messages[index],
                  image: messages[index].isMine ? myImage : _chat.image,
                  animation: _animations[messages[index]]!,
                ),
              ),
            ),
            _Composer(text: _text, focus: _focus, onSend: _send),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.text,
    required this.focus,
    required this.onSend,
  });

  final TextEditingController text;
  final FocusNode focus;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.fromLTRB(10, 4, 10, 10),
    color: Colors.white,
    shape: const StadiumBorder(),
    child: Padding(
      padding: const EdgeInsets.only(left: 18, right: 6),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: text,
              focusNode: focus,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration.collapsed(
                hintText: 'Send a message',
              ),
              onSubmitted: (_) => onSend(),
            ),
          ),
          // Rebuilds only the button while you type, not the whole screen.
          ListenableBuilder(
            listenable: text,
            builder: (_, _) => IconButton(
              tooltip: 'Send',
              color: AppColors.primary,
              icon: const Icon(Icons.send_rounded),
              onPressed: text.text.trim().isEmpty ? null : onSend,
            ),
          ),
        ],
      ),
    ),
  );
}
