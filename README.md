<h1 align="center">Friendly Chat</h1>
<p align="center">A small chat app that shows how animations work in Flutter.<br>
Made for the first Flutter Festival talk of Flutter Islamabad, "Uplift your UI in Flutter apps", on 20 February 2022.</p>

<p align="center"><img src="docs/screens.webp" alt="The chat list, a picture flying to the next screen, and a chat"></p>

## What you can learn here

| Idea | Where to look |
|---|---|
| **Hero**: a picture flies from the list to the chat | [`dash_avatar.dart`](lib/widgets/dash_avatar.dart) |
| **PageRouteBuilder**: your own speed and fade between screens | [`home_screen.dart`](lib/screens/home_screen.dart) |
| **AnimationController**: each message grows into place | [`chat_screen.dart`](lib/screens/chat_screen.dart) |
| **SizeTransition and FadeTransition**: older messages slide up instead of jumping | [`message_bubble.dart`](lib/widgets/message_bubble.dart) |
| **Ticker providers**: when to use the single one | [`chat_screen.dart`](lib/screens/chat_screen.dart) |
| **dispose**: what you have to clean up yourself, and why | [`chat_screen.dart`](lib/screens/chat_screen.dart) |
| **ListenableBuilder**: rebuild one button, not the whole screen | [`chat_screen.dart`](lib/screens/chat_screen.dart) |

The app uses no packages for any of this, and works without internet. Dash's answers are made up on the phone.

## Run it

You need [Flutter](https://docs.flutter.dev/get-started/install) 3.50 or newer.

```bash
git clone https://github.com/HassamTalha/friendly_chat_flutter_festival_22.git
cd friendly_chat_flutter_festival_22
flutter run
```

## Try this next

1. Change `transitionDuration` in `home_screen.dart` to three seconds and watch the Hero fly.
2. Remove `fly: true` from one of the two pictures. What happens, and why?
3. Swap `Curves.easeOutCubic` in `message_bubble.dart` for `Curves.elasticOut`.
4. Make the "Typing..." text move, with an `AnimationController` that repeats.

The code exactly as it was shown in the talk is under the tag [`talk-2022`](../../tree/talk-2022).

Talk and code by [Hassam Talha](https://hassam-talha.web.app). The [Quicksand](https://github.com/andrew-paglinawan/QuicksandFamily)
font is used under the [SIL Open Font License](fonts/OFL.txt). Dash is the mascot of Flutter.
