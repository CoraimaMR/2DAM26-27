import 'package:petshop/models/mascota.dart';
import 'package:petshop/models/cliente.dart';
import 'package:petshop/models/pedido.dart';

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

Iterable<Mascota> generarCatalogo(List<Mascota> mascota) sync* {
  for (final m in mascota) {
    if (m.especie == 'gato') {
      yield m;
    }
  }
}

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

Iterable<int> todos() sync* {
  yield 0;
  yield* numeros();
  yield 4;
}

Iterable<String> informePrecios(List<Mascota> mascotas) sync* {
  for (final mascota in mascotas) {
    yield '${mascota.nombre} - ${mascota.precio} €';
  }
}

Iterable<String> resumenMascotas(Iterable<Mascota> mascotas) sync* {
  for (final mascota in mascotas) {
    yield '${mascota.nombre} (${mascota.especie})';
  }
}

Iterable<String> informeClientes(Iterable<Cliente> clientes) sync* {
  for (final cliente in clientes) {
    yield '${cliente.nombre} - ${cliente.email}';
  }
}

Iterable<String> informePedidos(Iterable<Pedido> pedidos) sync* {
  for (final pedido in pedidos) {
    yield 'Pedido ${pedido.id}: ${pedido.cliente.nombre} -> '
        '${pedido.mascota.nombre}';
  }
}

Stream<String> ventasTiempoReal() async* {
  yield 'Venta de Toby';
  await Future.delayed(const Duration(seconds: 2));
  yield 'Venta de Luna';
  await Future.delayed(const Duration(seconds: 2));
  yield 'Venta de Nemo';
}

Stream<String> eventos() async* {
  yield 'Inicio';
  await Future.delayed(Duration(seconds: 5));
  yield 'Fin';
}
