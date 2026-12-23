import 'package:petshop/models/mascota.dart';
import 'package:petshop/services/estadisticas_service.dart';
import 'package:test/test.dart';

void main() {
  final servicio = EstadisticasService();
  final mascotas = [
    Mascota(1, 'Toby', 'Perro', 2, 500, true),
    Mascota(2, 'Luna', 'Gato', 1, 300, true),
  ];

  test('calcula valor total', () async {
    expect(await servicio.calcularValorTotal(mascotas), 800);
  });

  test('calcula precio medio', () async {
    expect(await servicio.calcularPrecioMedio(mascotas), 400);
  });

  test('calcula stock', () async {
    expect(await servicio.calcularStockTotal([10, 20, 30]), 60);
  });
}
