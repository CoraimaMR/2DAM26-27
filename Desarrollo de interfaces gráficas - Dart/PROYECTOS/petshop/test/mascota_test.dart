import 'dart:math';
import 'package:petshop/models/mascota.dart';
import 'package:test/test.dart';

void main() {
  group("Prueba objeto Mascota", () {
    test("Constructor principal", () {
      final mascota = Mascota(
        66,
        "Garfield",
        "Gato",
        4,
        900.0,
        true,
        null,
        "Come lasaña",
      );

      expect(mascota.id, equals(66));
      expect(mascota.nombre, equals("Garfield"));
      expect(mascota.especie, equals("Gato"));
      expect(mascota.edad, equals(4));
      expect(mascota.disponible, isTrue);
      expect(mascota.getDescuento, equals(null));
      expect(mascota.getObservaciones, equals("Come lasaña"));
    });

    late Mascota mascota;
    setUp(() {
      mascota = Mascota(
        66,
        "Garfield",
        "Gato",
        4,
        900.0,
        true,
        null,
        "Come lasaña",
      );
    });

    test("setter nombre mascota", () {
      mascota.nombre = "";
      expect(mascota.nombre, equals("Garfield"));
    });

    test("Mascota toString", () {
      final mascota = Mascota(
        66,
        "Garfield",
        "Gato",
        4,
        900.0,
        true,
        null,
        "Come lasaña",
      );

      expect(mascota.toString(), equals("Garfield (Gato) - Come lasaña"));
    });
  });

  group("Prueba", () {
    test('2 + 2 es 4', () {
      expect(2 + 2, 4);
    });
  }); //END GROUP

  test('Debe lanzar excepcion', () {
    expect(() => throw Exception(), throwsException);
  });
} //END MAIN
