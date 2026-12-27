import 'package:material_ui/material_ui.dart';

import '../data/chats.dart';
import '../theme.dart';
import '../widgets/chat_tile.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _chats = sampleChats(DateTime.now());

  /// Null while the search field is closed.
  String? _search;

  Future<void> _open(Chat chat) async {
    setState(() => chat.isNew = false);
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        // Slow enough to follow the picture as it flies.
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, _, _) => ChatScreen(chat: chat),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
    // Show the newest message in the list.
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final search = _search;
    final wanted = (search ?? '').trim().toLowerCase();
    final found = [
      for (final chat in _chats)
        if (chat.name.toLowerCase().contains(wanted) ||
            chat.messages.any((m) => m.text.toLowerCase().contains(wanted)))
          chat,
    ];
    return Scaffold(
      appBar: AppBar(
        title: search == null
            ? const Text('Friendly Chat')
            : TextField(
                autofocus: true,
                cursorColor: Colors.white,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration.collapsed(
                  hintText: 'Search names and messages',
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                onChanged: (text) => setState(() => _search = text),
              ),
        actions: [
          IconButton(
            tooltip: search == null ? 'Search' : 'Close search',
            icon: Icon(
              search == null ? Icons.search_rounded : Icons.close_rounded,
            ),
            onPressed: () =>
                setState(() => _search = search == null ? '' : null),
          ),
        ],
      ),
      body: Sheet(
        child: ListView(
          padding: const EdgeInsets.only(top: 24, bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                found.isEmpty ? 'Nothing found' : 'Messages',
                style: const TextStyle(
                  color: AppColors.ink,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            for (final chat in found)
              ChatTile(chat: chat, onTap: () => _open(chat)),
          ],
        ),
      ),
    );
  }
}
