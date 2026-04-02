import 'package:flutter_test/flutter_test.dart';

import 'package:emoji_dodge/main.dart';

void main() {
  testWidgets('Home screen renders key content', (WidgetTester tester) async {
    await tester.pumpWidget(const EmojiDodgeApp());

    expect(find.text('Emoji Dodge'), findsOneWidget);
    expect(find.text('Start Game'), findsOneWidget);
  });
}
