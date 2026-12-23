import 'food.dart';

/// Values entered from a food label. Calculations are for the stated portion,
/// not a personal intake recommendation.
class PortionInput {
  const PortionInput._(this.grams, this.kcal, this.protein, this.carbs, this.fat);
  final double grams, kcal, protein, carbs, fat;

  static double? number(String raw, {bool positive = false}) {
    final value = double.tryParse(raw.trim().replaceAll(',', '.'));
    if (value == null || !value.isFinite || (positive ? value <= 0 : value < 0)) {
      return null;
    }
    return value;
  }

  static PortionInput? parse(List<String> fields) {
    if (fields.length != 5) return null;
    final grams = number(fields[0], positive: true);
    final values = fields.skip(1).map((text) => number(text)).toList();
    if (grams == null || values.any((value) => value == null)) return null;
    final numbers = values.cast<double>();
    if (numbers.any((value) => !(grams * value / 100).isFinite)) return null;
    return PortionInput._(grams, numbers[0], numbers[1], numbers[2], numbers[3]);
  }

  Food toFood({required String name, required String date, String meal = 'Diğer'}) =>
      Food(name: name.trim(), meal: meal, date: date, grams: grams,
          kcal: kcal, protein: protein, carbs: carbs, fat: fat);
}
