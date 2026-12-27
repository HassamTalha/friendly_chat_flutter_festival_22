class Message {
  const Message(this.text, {required this.time, this.isMine = false});

  final String text;
  final DateTime time;
  final bool isMine;
}

class Chat {
  Chat({
    required this.name,
    required this.image,
    required this.replies,
    required Message first,
    this.isNew = false,
  }) : messages = [first];

  final String name;
  final String image;

  /// What this Dash answers, one after the other.
  final List<String> replies;

  /// Oldest first.
  final List<Message> messages;
  bool isNew;

  Message get last => messages.last;
}

/// The person who uses the app.
const myImage = 'assets/dash/dash.png';

List<Chat> sampleChats(DateTime now) {
  Message ago(int minutes, String text) =>
      Message(text, time: now.subtract(Duration(minutes: minutes)));

  return [
    Chat(
      name: 'Dash Amigo',
      image: 'assets/dash/amigo_dash.png',
      isNew: true,
      first: ago(4, 'Hey Amigo! Wassup?'),
      replies: ['Coffee later?', 'Haha, good one!', 'See you there, Amigo!'],
    ),
    Chat(
      name: 'Dash Designer',
      image: 'assets/dash/dash_designer.png',
      first: ago(38, 'Farewell my friend <3'),
      replies: ['Two pixels to the left, please.', 'Now it is perfect.'],
    ),
    Chat(
      name: 'Dash Artist',
      image: 'assets/dash/artist_dash.png',
      isNew: true,
      first: ago(65, 'Man, you are doing great!'),
      replies: ['I will paint that!', 'Blue. It has to be blue.'],
    ),
    Chat(
      name: 'Dashila',
      image: 'assets/dash/dashila.png',
      first: ago(180, "Let's hang out tonight :)"),
      replies: ['I bought the tickets!', 'Bring popcorn.'],
    ),
    Chat(
      name: 'Dash Boss',
      image: 'assets/dash/dashoss.png',
      first: ago(300, 'I need you in my office.'),
      replies: ['Is it done yet?', 'Good. Take tomorrow off.'],
    ),
    Chat(
      name: 'Dash Dev',
      image: 'assets/dash/developer_dash.png',
      first: ago(420, 'Still catching sneaky bugs? :P'),
      replies: ['Works on my machine.', 'Did you try a hot restart?'],
    ),
  ];
}
