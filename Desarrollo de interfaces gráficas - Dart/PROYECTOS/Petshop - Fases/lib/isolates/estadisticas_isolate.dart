import 'dart:isolate';
import 'package:petshop/models/mascota.dart';

Future<double> calcularValorCatalogo(List<Mascota> mascotas) {
  return Isolate.run(
    () => mascotas.fold<double>(0, (total, mascota) => total + mascota.precio),
  );
}
