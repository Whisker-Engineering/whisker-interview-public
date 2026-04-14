import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:whisker_interview/app.dart';

void main() {
  testWidgets('App renders login page', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: VetRecordsApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to\nVet Records'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
  });
}
