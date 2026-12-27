import 'package:flutter_test/flutter_test.dart';
import 'package:friendly_chat/main.dart';
import 'package:friendly_chat/widgets/chat_tile.dart';
import 'package:friendly_chat/widgets/dash_avatar.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('sends a message and gets an answer', (tester) async {
    await tester.pumpWidget(const FriendlyChatApp());
    await tester.tap(find.text('Dash Amigo'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Hello Dash');
    await tester.pump();
    await tester.tap(find.byTooltip('Send'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Hello Dash'), findsOneWidget);
    expect(find.text('Typing...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();
    expect(find.text('Coffee later?'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Coffee later?'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('does not send an empty message', (tester) async {
    await tester.pumpWidget(const FriendlyChatApp());
    await tester.tap(find.text('Dash Boss'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '   ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Typing...'), findsNothing);
  });

  testWidgets('can leave while Dash is typing', (tester) async {
    await tester.pumpWidget(const FriendlyChatApp());
    await tester.tap(find.text('Dash Designer'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Bye');
    await tester.pump();
    await tester.tap(find.byTooltip('Send'));
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Bye'), findsOneWidget);
  });

  testWidgets('flies the picture to the next screen', (tester) async {
    await tester.pumpWidget(const FriendlyChatApp());
    final tile = find.widgetWithText(ChatTile, 'Dash Artist');
    final avatar = find.descendant(of: tile, matching: find.byType(DashAvatar));
    expect(tester.widget<DashAvatar>(avatar).fly, isTrue);
    await tester.tap(tile);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
    await tester.pumpAndSettle();
  });

  testWidgets('searches names and messages', (tester) async {
    await tester.pumpWidget(const FriendlyChatApp());
    await tester.tap(find.byTooltip('Search'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'office');
    await tester.pump();
    expect(find.byType(ChatTile), findsOneWidget);
    expect(find.text('Dash Boss'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'zebra');
    await tester.pump();
    expect(find.text('Nothing found'), findsOneWidget);
  });
}
