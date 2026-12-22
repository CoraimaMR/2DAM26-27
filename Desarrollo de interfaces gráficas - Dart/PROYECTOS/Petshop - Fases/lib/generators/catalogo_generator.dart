import 'package:petshop/models/mascota.dart';

Iterable<Mascota> catalogoCompleto(Iterable<Mascota> mascotas) sync* {
  yield* mascotas;
}

Iterable<Mascota> mascotasDisponibles(Iterable<Mascota> mascotas) sync* {
  for (final mascota in mascotas) {
    if (mascota.disponible) {
      yield mascota;
    }
  }
}

Iterable<Mascota> mascotasPremium(Iterable<Mascota> mascotas) sync* {
  for (final mascota in mascotas) {
    if (mascota.precio > 300) {
      yield mascota;
    }
  }
}
