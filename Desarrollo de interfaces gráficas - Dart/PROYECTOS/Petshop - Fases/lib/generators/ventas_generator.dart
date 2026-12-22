Stream<String> ventasTiempoReal({
  Duration intervalo = const Duration(milliseconds: 10),
}) async* {
  yield 'Venta: Toby';
  await Future<void>.delayed(intervalo);
  yield 'Venta: Luna';
  await Future<void>.delayed(intervalo);
  yield 'Venta: Piolín';
  await Future<void>.delayed(intervalo);
  yield 'Venta: Nemo';
}
