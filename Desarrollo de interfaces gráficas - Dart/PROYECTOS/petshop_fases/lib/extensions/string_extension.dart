extension StringExtension on String {
  String capitalizar() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String ocultarEmail() {
    final separador = indexOf('@');
    if (separador < 0) return this;
    if (separador == 0) return '@${substring(1)}';
    return '${this[0]}***${substring(separador)}';
  }
}
