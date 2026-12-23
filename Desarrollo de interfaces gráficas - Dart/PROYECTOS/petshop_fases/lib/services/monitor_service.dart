import 'dart:async';

class MonitorService {
  Stream<String> mascotasStream() async* {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield 'Nueva mascota: Toby';
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield 'Mascota actualizada: Luna';
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield 'Mascota eliminada: Nemo';
  }

  Stream<String> pedidosStream() async* {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield 'Nuevo pedido #101';
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield 'Nuevo pedido #102';
  }

  Stream<String> stockStream() async* {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield 'Stock actualizado: Pienso';
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield 'Stock actualizado: Correa';
  }
}
