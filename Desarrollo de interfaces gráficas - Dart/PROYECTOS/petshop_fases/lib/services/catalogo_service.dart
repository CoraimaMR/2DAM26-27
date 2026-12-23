import 'package:petshop/models/mascota.dart';

class CatalogoService {
  final List<Mascota> mascotas;

  CatalogoService([Iterable<Mascota>? mascotas])
    : mascotas = List<Mascota>.from(mascotas ?? const []);

  Set<String> obtenerCategorias() =>
      mascotas.map((mascota) => mascota.especie).toSet();

  Iterable<Mascota> disponibles() =>
      mascotas.where((mascota) => mascota.disponible);

  Iterable<Mascota> premium({double minimo = 300}) =>
      mascotas.where((mascota) => mascota.precio > minimo);

  double valorTotal() =>
      mascotas.fold<double>(0, (total, mascota) => total + mascota.precio);
}
