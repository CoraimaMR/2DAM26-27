class Par<K, V> {
  K clave;
  V valor;

  Par(this.clave, this.valor);

  @override
  String toString() => '$clave -> $valor';
}
