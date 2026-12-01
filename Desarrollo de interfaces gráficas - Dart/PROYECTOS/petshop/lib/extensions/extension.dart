import 'package:petshop/models/mascota.dart';

extension PrecioExtension on double {
  String toEuro() => '${toStringAsFixed(2)} €';

  double aplicarIVA([double porcentaje = 21]) {
    final tasa = porcentaje > 1 ? porcentaje / 100 : porcentaje;
    return this * (1 + tasa);
  }

  double aplicarDescuento([double porcentaje = 10]) {
    final tasa = porcentaje > 1 ? porcentaje / 100 : porcentaje;
    return this * (1 - tasa);
  }
}

extension NombreExtension on String {
  String capitalizar() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  String ocultarEmail() {
    final separador = indexOf('@');
    if (separador < 0) return this;
    if (separador == 0) return '@${substring(1)}';
    return '${this[0]}***${substring(separador)}';
  }
}

extension FechaExtension on DateTime {
  String formatoSimple() {
    return '$day/$month/$year';
  }
}

extension MascotaExtension on Mascota {
  bool esCara() => precio >= 300;

  bool esEconomica() => precio < 100;

  String resumen() {
    return '${nombre.capitalizar()} - ${especie.capitalizar()} - ${precio.toEuro()}';
  }
}
