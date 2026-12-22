import 'package:petshop/extensions/precio_extension.dart';
import 'package:petshop/extensions/string_extension.dart';
import 'package:petshop/models/mascota.dart';

extension MascotaExtension on Mascota {
  bool esCara() => precio >= 300;

  bool esEconomica() => precio < 100;

  String resumen() =>
      '${nombre.capitalizar()} - ${especie.capitalizar()} - ${precio.toEuro()}';
}
