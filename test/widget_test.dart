// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:midterm/main.dart'; // matches pubspec name: midterm

void main() {
  testWidgets('Splash goes to Login after 3 seconds', (WidgetTester tester) async {
    // Pump your app (root is MidtermApp, not MyApp)
    await tester.pumpWidget(const LexiLearnApp());

    // Splash first (shows "Midterm")
    expect(find.text('Midterm'), findsOneWidget);

    // Advance time by 3s to trigger navigation
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Now the Login screen should be visible
    expect(find.text('Login'), findsOneWidget);
    expect(find.text("Don't have an account? Register"), findsOneWidget);
  });
}