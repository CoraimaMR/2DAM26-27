import 'dart:isolate';

Future<int> calcularStockTotal(List<int> cantidades) {
  return Isolate.run(
    () => cantidades.fold<int>(0, (total, cantidad) => total + cantidad),
  );
}
