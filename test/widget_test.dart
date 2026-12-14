import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/main.dart';

void main() {
  testWidgets('main screen shows the requested UI elements', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(find.byIcon(Icons.chat_bubble_outline), findsOneWidget);
  });

  testWidgets('chat button opens a modal and chat controls remain usable', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.chat_bubble_outline));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('Chat'), findsOneWidget);
    expect(find.text('Hi! How can I help you?'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'hi');
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'hi',
    );
    final sendButton = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.send),
    );
    sendButton.onPressed!.call();
    await tester.pumpAndSettle();

    expect(find.byType(MessageBubble), findsNWidgets(3));
    expect(find.text('hi'), findsOneWidget);
    expect(find.text('Hello! What can I do for you?'), findsOneWidget);

    await tester.tap(find.byTooltip('Close chat'));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
  });
}
