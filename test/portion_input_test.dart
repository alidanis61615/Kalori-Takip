import 'package:flutter_test/flutter_test.dart';
import 'package:kalori_hesaplayici/models/portion_input.dart';

void main() {
  test('Porsiyonda virgüllü etiket değerleri ölçeklenir', () {
    final input = PortionInput.parse(['150', '60,5', '3,5', '4,7', '3,3'])!;
    final result = input.toFood(name: 'Örnek', date: '2026-12-23');
    expect(result.energy, closeTo(90.75, 0.001));
    expect(result.p, closeTo(5.25, 0.001));
    expect(result.c, closeTo(7.05, 0.001));
    expect(result.f, closeTo(4.95, 0.001));
  });
  test('Sıfır enerji ve makrolar geçerlidir', () {
    expect(PortionInput.parse(['100','0','0','0','0'])!.kcal, 0);
  });
  test('Negatif, sıfır porsiyon, sonsuz, boş ve taşan değerler reddedilir', () {
    for (final fields in [
      ['0','60','0','0','0'],
      ['-10','60','0','0','0'],
      ['100','NaN','0','0','0'],
      ['100','Infinity','0','0','0'],
      ['100','-1','0','0','0'],
      ['100','','0','0','0'],
      ['1e308','1e308','0','0','0'],
    ]) {
      expect(PortionInput.parse(fields), isNull);
    }
  });
}
