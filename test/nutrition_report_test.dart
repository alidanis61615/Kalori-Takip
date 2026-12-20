import 'package:flutter_test/flutter_test.dart';
import 'package:kalori_hesaplayici/models/food.dart';
import 'package:kalori_hesaplayici/services/nutrition_report.dart';

void main() {
  test('Report includes only the selected day and scaled values', () {
    Food food(String date, String name) => Food(
      name: name, meal: 'Öğle', date: date,
      grams: 150, kcal: 100, protein: 10, carbs: 5, fat: 2,
    );
    final report = nutritionReport(date: DateTime(2026, 12, 20),
      foods: [food('2026-12-20', 'Örnek'), food('2026-12-19', 'Başka')],
      water: 250);
    expect(report, contains('150.0 kcal'));
    expect(report, contains('15.0 g'));
    expect(report, contains('250 ml'));
    expect(report, isNot(contains('Başka')));
  });
  test('Empty reports distinguish missing data', () {
    final report = nutritionReport(date: DateTime(2026), foods: [], water: 0);
    expect(report, contains('Besin kaydı yok'));
  });
}
