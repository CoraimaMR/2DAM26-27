import 'package:petshop/models/cliente.dart';
import 'package:petshop/models/mascota.dart';

Iterable<String> informePrecios(Iterable<Mascota> mascotas) sync* {
  for (final mascota in mascotas) {
    yield '${mascota.nombre} - ${mascota.precio.toStringAsFixed(2)} €';
  }
}

Iterable<String> informeClientes(Iterable<Cliente> clientes) sync* {
  for (final cliente in clientes) {
    yield '${cliente.nombre} - ${cliente.email}';
  }
}
