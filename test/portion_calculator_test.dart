import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kalori_hesaplayici/screens/portion_calculator.dart';
import 'package:kalori_hesaplayici/models/food.dart';

void main() {
  testWidgets('Hesap sonucu anlık değişir ve onayla aktarılır', (tester) async {
    Food? returned;
    await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) =>
      Scaffold(body: TextButton(
        onPressed: () async {
          returned = await Navigator.of(context).push<Food>(MaterialPageRoute(
            builder: (_) => const PortionCalculator(date: '2026-12-23')));
        },
        child: const Text('Aç'),
      )),
    )));
    await tester.tap(find.text('Aç'));
    await tester.pumpAndSettle();
    final grams = find.byKey(const ValueKey('portion-field-0'));
    final energy = find.byKey(const ValueKey('portion-field-1'));
    await tester.ensureVisible(grams);
    await tester.enterText(grams, '150');
    await tester.ensureVisible(energy);
    await tester.enterText(energy, '60,5');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byKey(const ValueKey('portion-energy')), -250,
      scrollable: find.byType(Scrollable).first);
    expect(find.text('90.8 kcal'), findsOneWidget);
    expect(returned, isNull);
    await tester.scrollUntilVisible(find.text('Öğüne aktar'), 250,
      scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Öğüne aktar'));
    await tester.pumpAndSettle();
    expect(returned?.energy, closeTo(90.75, 0.001));
    expect(returned?.date, '2026-12-23');
  });
}
