import 'package:petshop/models/cliente.dart';
import 'package:test/test.dart';

void main() {
  test('Cliente conserva datos opcionales', () {
    final cliente = Cliente(1, 'Ana', 'ana@email.com', null, null);
    expect(cliente.telefono, isNull);
    expect(cliente.direccion, isNull);
  });
}
