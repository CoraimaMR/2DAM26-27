import 'dart:isolate';

import 'package:petshop/models/mascota.dart';

class EstadisticasService {
  Future<double> calcularVentasTotales(List<double> ventas) {
    return Isolate.run(
      () => ventas.fold<double>(0, (total, venta) => total + venta),
    );
  }

  Future<double> calcularValorTotal(List<Mascota> mascotas) {
    final precios = mascotas.map((mascota) => mascota.precio).toList();
    return Isolate.run(
      () => precios.fold<double>(0, (total, precio) => total + precio),
    );
  }

  Future<double> calcularPrecioMedio(List<Mascota> mascotas) {
    final precios = mascotas.map((mascota) => mascota.precio).toList();
    return Isolate.run(() {
      if (precios.isEmpty) {
        return 0;
      }
      final total = precios.fold<double>(0, (suma, precio) => suma + precio);
      return total / precios.length;
    });
  }

  Future<int> calcularStockTotal(List<int> cantidades) {
    return Isolate.run(
      () => cantidades.fold<int>(0, (total, cantidad) => total + cantidad),
    );
  }

  Future<Map<String, double>> calcularEstadisticasMillonMascotas() {
    return Isolate.run(() {
      final mascotas = List<Mascota>.generate(
        1000000,
        (indice) => Mascota(
          indice + 1,
          'Mascota ${indice + 1}',
          'Perro',
          1,
          ((indice % 1000) + 1).toDouble(),
          true,
          null,
          null,
        ),
        growable: false,
      );
      final precios = mascotas.map((mascota) => mascota.precio);
      var suma = 0.0;
      var minimo = double.infinity;
      var maximo = double.negativeInfinity;

      for (final precio in precios) {
        suma += precio;
        if (precio < minimo) {
          minimo = precio;
        }
        if (precio > maximo) {
          maximo = precio;
        }
      }

      return {
        'media': suma / mascotas.length,
        'maximo': maximo,
        'minimo': minimo,
      };
    });
  }
}

void enviarMensajeDeProgreso(SendPort sendPort) {
  sendPort.send('Procesamiento de estadísticas completado');
}
