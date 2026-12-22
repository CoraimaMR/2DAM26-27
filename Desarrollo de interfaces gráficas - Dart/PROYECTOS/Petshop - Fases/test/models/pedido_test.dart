import 'package:petshop/models/cliente.dart';
import 'package:petshop/models/mascota.dart';
import 'package:petshop/models/pedido.dart';
import 'package:test/test.dart';

void main() {
  test('Pedido relaciona cliente y mascota', () {
    final cliente = Cliente(1, 'Ana', 'ana@email.com', null, null);
    final mascota = Mascota(1, 'Toby', 'Perro', 2, 500, true);
    final pedido = Pedido(1, cliente, mascota, null, null);

    expect(pedido.cliente, cliente);
    expect(pedido.mascota, mascota);
  });
}
