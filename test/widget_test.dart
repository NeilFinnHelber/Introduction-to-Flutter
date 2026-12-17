import 'package:flutter_starters_examples/examples/homework_tracker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('adds a new task', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byIcon(Icons.add));
    // Wait until the second screen has opened.
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Maths');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Maths'), findsOneWidget);
    expect(find.text('Homework (1 open)'), findsOneWidget);
  });
}
