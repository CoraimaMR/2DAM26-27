import 'package:petshop/models/mascota.dart';
import 'package:test/test.dart';

void main() {
  group('Mascota', () {
    late Mascota mascota;

    setUp(() {
      mascota = Mascota(1, 'Toby', 'Perro', 2, 500, true, null, 'Vacunado');
    });

    test('guarda sus datos principales', () {
      expect(mascota.nombre, 'Toby');
      expect(mascota.especie, 'Perro');
      expect(mascota.precio, 500);
    });

    test('valida el setter de nombre', () {
      mascota.nombre = '';
      expect(mascota.nombre, 'Toby');
      mascota.nombre = 'Max';
      expect(mascota.nombre, 'Max');
    });

    test('muestra observaciones', () {
      expect(mascota.toString(), 'Toby (Perro) - Vacunado');
    });
  });
}
