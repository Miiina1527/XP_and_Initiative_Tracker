import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/widgets/conditions_editor.dart';

void main() {
  testWidgets('validates, adds and removes a timed condition', (tester) async {
    var conditions = <String, int>{};
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) => ConditionsEditor(
            conditions: conditions,
            onChanged: (value) async => setState(() => conditions = value),
          ),
        ),
      ),
    ));

    await tester.tap(find.byType(ActionChip));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Prone');
    await tester.enterText(find.byType(TextFormField).last, '0');
    await tester.tap(find.text('add'));
    await tester.pumpAndSettle();
    expect(conditions, isEmpty);

    await tester.enterText(find.byType(TextFormField).last, '2');
    await tester.tap(find.text('add'));
    await tester.pumpAndSettle();
    expect(conditions, {'Prone': 2});
    expect(find.text('Prone: 2'), findsOneWidget);

    tester.widget<InputChip>(find.byType(InputChip)).onDeleted!();
    await tester.pumpAndSettle();
    expect(conditions, isEmpty);
  });
}
