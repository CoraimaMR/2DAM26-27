import 'package:petshop/extensions/mascota_extension.dart';
import 'package:petshop/models/mascota.dart';
import 'package:test/test.dart';

void main() {
  test('clasifica una mascota cara', () {
    final mascota = Mascota(1, 'Toby', 'Perro', 2, 500, true);
    expect(mascota.esCara(), isTrue);
    expect(mascota.esEconomica(), isFalse);
  });
}
