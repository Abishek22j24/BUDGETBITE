import 'package:budgetbite/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('calculates and displays the food cost ratio', (tester) async {
    await tester.pumpWidget(const BudgetBiteApp());

    await tester.enterText(find.byType(TextFormField).at(0), '5000');
    await tester.enterText(find.byType(TextFormField).at(1), '850');
    await tester.tap(find.text('Calculate my ratio'));
    await tester.pumpAndSettle();

    expect(find.text('17.0%'), findsOneWidget);
    expect(find.text('of your monthly income goes to food.'), findsOneWidget);
  });

  testWidgets('requires a positive income', (tester) async {
    await tester.pumpWidget(const BudgetBiteApp());

    await tester.enterText(find.byType(TextFormField).at(0), '0');
    await tester.enterText(find.byType(TextFormField).at(1), '100');
    await tester.tap(find.text('Calculate my ratio'));
    await tester.pumpAndSettle();

    expect(find.text('Income must be greater than zero.'), findsOneWidget);
    expect(find.byKey(const ValueKey('ratio-value')), findsNothing);
  });
}
