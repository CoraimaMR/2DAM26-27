import 'package:petshop/extensions/fecha_extension.dart';
import 'package:test/test.dart';

void main() {
  test('formatea una fecha', () {
    expect(DateTime(2026, 11, 6).formatoSimple(), '6/11/2026');
  });
}
