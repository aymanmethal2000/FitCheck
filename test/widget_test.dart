import 'package:flutter_test/flutter_test.dart';

import 'package:men_store/main.dart';

void main() {
  testWidgets('App loads and shows splash screen', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const FitCheckApp());

    // Verify splash screen appears (example text/logo)
    expect(find.text('FITCHECK'), findsOneWidget);
  });
}
