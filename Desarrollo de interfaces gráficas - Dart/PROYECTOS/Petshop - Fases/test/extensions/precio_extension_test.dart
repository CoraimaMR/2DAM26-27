import 'package:petshop/extensions/precio_extension.dart';
import 'package:test/test.dart';

void main() {
  test('formatea euros', () {
    expect(25.5.toEuro(), '25.50 €');
  });

  test('aplica IVA y descuento', () {
    expect(100.0.aplicarIVA(21), closeTo(121, 0.0001));
    expect(100.0.aplicarDescuento(10), closeTo(90, 0.0001));
  });
}
