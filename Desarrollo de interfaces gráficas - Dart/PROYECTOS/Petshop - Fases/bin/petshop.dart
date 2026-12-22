import 'package:petshop/extensions/mascota_extension.dart';
import 'package:petshop/models/mascota.dart';
import 'package:petshop/services/venta_service.dart';

Future<void> main() async {
  final mascotas = [
    Mascota(1, 'Toby', 'Perro', 2, 500, true),
    Mascota(2, 'Luna', 'Gato', 1, 300, true),
    Mascota(3, 'Piolín', 'Ave', 1, 120, true),
    Mascota(4, 'Nemo', 'Pez', 1, 25, true),
  ];
  final ventas = VentaService();

  print('===== CATÁLOGO PETSHOP =====');
  for (final mascota in mascotas) {
    print(mascota.resumen());
  }

  print('\n===== PRECIOS =====');
  for (final mascota in mascotas) {
    print(
      '${mascota.nombre}: ${ventas.calcularDescuento(mascota.precio)} € '
      'con descuento',
    );
  }
}
