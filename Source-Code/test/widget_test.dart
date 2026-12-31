import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Feeora home page and navigation render properly', (tester) async {
    await tester.pumpWidget(const FeeoraApp());

    expect(find.text('Feeora'), findsOneWidget);
    expect(find.text('Pending Balance'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Fees'), findsOneWidget);
    expect(find.text('History'), findsWidgets);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();
    expect(find.text('₹ ••,•••'), findsWidgets);
  });

  testWidgets('Bottom navigation switches tabs cleanly', (tester) async {
    await tester.pumpWidget(const FeeoraApp());

    await tester.tap(find.text('Fees'));
    await tester.pumpAndSettle();
    expect(find.text('Tuition Fee — Term 2'), findsWidgets);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Feeora Student Account'), findsOneWidget);
  });
}
