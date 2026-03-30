import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:testapp/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Acceptance Test: Counter increments', (WidgetTester tester) async {
    // Start the app
    await tester.pumpWidget(const MyApp(title: 'Flutter Demo Home Page'));

    // Wait for UI to settle
    await tester.pumpAndSettle();

    // Step 1: Verify initial state
    expect(find.text('0'), findsOneWidget);

    // Step 2: Tap increment button
    await tester.tap(find.byTooltip('Increment'));
    await tester.pumpAndSettle();

    // Step 3: Verify result
    expect(find.text('1'), findsOneWidget);
  });
}