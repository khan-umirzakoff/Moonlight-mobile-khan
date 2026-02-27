import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_shell/src/app.dart';

void main() {
  testWidgets('Shell home renders bridge actions', (WidgetTester tester) async {
    await tester.pumpWidget(const MoonlightShellApp());
    await tester.pumpAndSettle();

    expect(find.text('Moonlight Flutter Shell'), findsOneWidget);
    expect(find.text('Check Native Bridge'), findsOneWidget);
    expect(find.text('Open Native Host List'), findsOneWidget);
  });
}
