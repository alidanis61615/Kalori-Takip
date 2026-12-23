import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kalori_hesaplayici/app.dart';
import 'package:kalori_hesaplayici/controllers/nutrition_controller.dart';
import 'package:kalori_hesaplayici/models/food.dart';
import 'package:kalori_hesaplayici/services/store.dart';
import 'package:kalori_hesaplayici/utils/date.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Android: filled screens, water, backup and database reopening', (
    tester,
  ) async {
    final store = Store.instance;
    // This workflow starts a fresh disposable emulator. All records are fictional demo data.
    expect(await store.foods(), isEmpty);
    for (var i = 0; i < 7; i++) {
      final date = day(DateTime.now().subtract(Duration(days: i)));
      for (final item in [
        (name: 'Yulaf ve yoğurt', meal: 'Kahvaltı', kcal: 350.0),
        (name: 'Tavuklu pilav', meal: 'Öğle', kcal: 550.0),
        (name: 'Sebzeli akşam öğünü', meal: 'Akşam', kcal: 400.0),
        (name: 'Meyve ve kuruyemiş', meal: 'Atıştırmalık', kcal: 180.0),
      ]) {
        await store.add(
          Food(
            name: item.name,
            meal: item.meal,
            date: date,
            grams: 100,
            kcal: item.kcal - i * 4,
            protein: 18,
            carbs: 35,
            fat: 9,
          ),
        );
      }
      await store.addWater(date, 1750 - i * 100);
      await store.addWeight(date, 78.5 + i * .1);
    }
    final data = NutritionController(store: store);
    await data.reload();
    await tester.pumpWidget(CalorieApp(controller: data));
    await tester.pumpAndSettle();
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle();
    var recordingStarted = false;
    Future<void> capture(String name) async {
      if (!recordingStarted) {
        debugPrint('PORTFOLIO_VIDEO_START');
        recordingStarted = true;
      }
      await binding.takeScreenshot(name);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(seconds: 5)),
      );
      await tester.pumpAndSettle();
    }

    expect(data.calories, 1480);
    expect(data.today.length, 4);
    await capture('kalori-gun-ozeti');
    await tester.drag(find.byType(ListView).first, const Offset(0, -430));
    await tester.pumpAndSettle();
    await capture('kalori-ogunler');
    await tester.tap(find.text('Trendler'));
    await tester.pumpAndSettle();
    await capture('kalori-trendler');
    await tester.scrollUntilVisible(
      find.text('Haftalık kalori grafiği'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await capture('kalori-grafik');
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    await capture('kalori-profil');
    await tester.tap(find.text('Bugün'));
    await tester.pumpAndSettle();
    // Returning to Today restores its previous PageStorage scroll offset.
    // Reset the outer vertical list so the calendar is not under the AppBar.
    final todayScroll = find.descendant(
      of: find.byKey(const PageStorageKey('today_tab')),
      matching: find.byType(Scrollable),
    ).first;
    tester.state<ScrollableState>(todayScroll).position.jumpTo(0);
    await tester.pumpAndSettle();
    final calendar = find.widgetWithIcon(
      TextButton, Icons.calendar_month_outlined,
    ).hitTestable();
    expect(calendar, findsOneWidget);
    await tester.tap(calendar);
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);
    await capture('kalori-takvim');
    Navigator.of(tester.element(find.byType(DatePickerDialog))).pop();
    await tester.pumpAndSettle();
    final searchField = find.byWidgetPredicate((widget) =>
      widget is TextField && widget.decoration?.hintText == 'Kayıtlarda besin ara');
    await tester.scrollUntilVisible(searchField, 300, scrollable: todayScroll);
    await Scrollable.ensureVisible(tester.element(searchField), alignment: 0.5);
    await tester.pumpAndSettle();
    expect(searchField.hitTestable(), findsOneWidget);
    await tester.enterText(searchField, 'Yulaf');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    expect(data.visibleFoods.length, 1);
    await capture('kalori-besin-arama');
    data.setSearch('');
    await tester.tap(find.text('Raporlar'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Gün raporunu kopyala'), 200,
      scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await capture('kalori-gun-raporu');
    await tester.tap(find.byTooltip('Porsiyon hesaplayıcı'));
    await tester.pumpAndSettle();
    final portionGrams = find.byKey(const ValueKey('portion-field-0'));
    final portionEnergy = find.byKey(const ValueKey('portion-field-1'));
    await tester.scrollUntilVisible(portionGrams, 200,
      scrollable: find.byType(Scrollable).first);
    await tester.enterText(portionGrams, '150');
    await tester.scrollUntilVisible(portionEnergy, 200,
      scrollable: find.byType(Scrollable).first);
    await tester.enterText(portionEnergy, '60,5');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    tester.state<ScrollableState>(find.byType(Scrollable).first).position.jumpTo(0);
    await tester.pumpAndSettle();
    expect(find.text('90.8 kcal'), findsOneWidget);
    expect(data.today.length, 4);
    await capture('kalori-porsiyon-hesaplayici');
    Navigator.of(tester.element(find.byKey(const ValueKey('portion-energy')))).pop();
    await tester.pumpAndSettle();
    debugPrint('PORTFOLIO_VIDEO_END');
    final backup = await store.exportBackup();
    await store.restoreBackup(await store.validateBackup(backup));
    await data.reload();
    expect(data.today.length, 4);
    expect(data.water, 1750);
    await tester.pumpWidget(const SizedBox.shrink());
    data.dispose();
    await store.close();
    final reopened = NutritionController(store: store);
    await reopened.reload();
    await tester.pumpWidget(CalorieApp(controller: reopened));
    await tester.pumpAndSettle();
    expect(reopened.today.length, 4);
    expect(reopened.calories, 1480);
    expect(reopened.water, 1750);
    expect(find.text('1480 / 2200 kcal'), findsWidgets);
  });
}
