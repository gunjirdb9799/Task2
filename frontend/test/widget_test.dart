import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/main.dart';

void main() {
  testWidgets('shows the user data form', (WidgetTester tester) async {
    await tester.pumpWidget(const UserDataApp());

    expect(find.text('Submit user data'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Message'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });
}
