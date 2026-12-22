import 'package:petshop/models/pedido.dart';

Iterable<String> informePedidos(Iterable<Pedido> pedidos) sync* {
  for (final pedido in pedidos) {
    yield 'Pedido ${pedido.id}: ${pedido.cliente.nombre} -> '
        '${pedido.mascota.nombre}';
  }
}
