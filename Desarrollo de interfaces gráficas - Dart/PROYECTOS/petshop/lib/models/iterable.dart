import 'package:petshop/models/mascota.dart';

Iterable<int> numeros() sync* {
  yield 1;
  yield 2;
  yield 3;
}

Iterable<String> nombres() sync* {
  yield 'Coraima';
  yield 'Francisco';
  yield 'Olga';
}

Iterable<Mascota> generarCatalogo(List<Mascota>mascota) sync* {
  for(final m in mascota) {
    if(m.especie == 'gato') {
      yield m;
    }
  }
}

Iterable<int> todos() sync* {
  yield 0;
  yield* numeros();
  yield 4;
}

Iterable<String> informePrecios(List<Mascota> mascotas) sync* {
  for (final mascota in mascotas) {
    yield mascota.toString();
  }
}

Stream<String> eventos() async* {
  yield 'Inicio';
  await Future.delayed(Duration(seconds: 5));
  yield 'Fin';
}