// Basic ZeroTrust app test
import 'package:flutter_test/flutter_test.dart';
import 'package:zero_trust/main.dart';

void main() {
  testWidgets('ZeroTrust app loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ZeroTrustApp());

    // Verify that the app loads with bottom navigation
    expect(find.text('Breaches'), findsOneWidget);
    expect(find.text('Links'), findsOneWidget);
    expect(find.text('Risk'), findsOneWidget);
    expect(find.text('Coach'), findsOneWidget);
  });
}
