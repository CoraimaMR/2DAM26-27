import 'package:petshop/services/venta_service.dart';
import 'package:test/test.dart';

void main() {
  final servicio = VentaService();

  test('aplica descuento', () {
    expect(servicio.calcularDescuento(100), 90);
  });

  test('aplica IVA', () {
    expect(servicio.calcularPrecioConIVA(100), closeTo(121, 0.0001));
  });

  test('calcula envío', () {
    expect(servicio.calcularEnvio(35), '5 €');
    expect(servicio.calcularEnvio(50), 'Gratis');
  });
}
