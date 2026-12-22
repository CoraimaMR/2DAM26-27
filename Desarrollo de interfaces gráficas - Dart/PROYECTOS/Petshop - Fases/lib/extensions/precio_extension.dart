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
