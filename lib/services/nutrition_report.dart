import '../models/food.dart';
import '../utils/date.dart';

/// A descriptive report of user-entered records, not a dietary recommendation.
String nutritionReport({
  required DateTime date,
  required List<Food> foods,
  required int water,
}) {
  final entries = foods.where((food) => food.date == day(date)).toList();
  final energy = entries.fold<double>(0, (sum, food) => sum + food.energy);
  final protein = entries.fold<double>(0, (sum, food) => sum + food.p);
  final carbs = entries.fold<double>(0, (sum, food) => sum + food.c);
  final fat = entries.fold<double>(0, (sum, food) => sum + food.f);
  return [
    'Kalori Takip | ${day(date)}',
    'Manuel kayıt sayısı: ${entries.length}',
    if (entries.isEmpty) 'Besin kaydı yok; bu, tüketim olmadığı anlamına gelmez.',
    'Kayıtlı enerji: ${energy.toStringAsFixed(1)} kcal',
    'Protein: ${protein.toStringAsFixed(1)} g',
    'Karbonhidrat: ${carbs.toStringAsFixed(1)} g',
    'Yağ: ${fat.toStringAsFixed(1)} g',
    'Kayıtlı su: $water ml',
    '',
    ...entries.map((food) => '${food.meal}: ${food.name} · ${food.grams.toStringAsFixed(1)} g'),
    '',
    'Yalnızca girilen kayıtları gösterir. Sağlık veya beslenme tavsiyesi değildir.',
  ].join('\n');
}
