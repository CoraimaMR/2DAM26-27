import 'dart:async';

class RealtimeService {
  Stream<Map<String, dynamic>> cambiosMascotas() async* {
    yield {'tipo': 'insert', 'nombre': 'Toby'};
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield {'tipo': 'update', 'nombre': 'Luna'};
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield {'tipo': 'delete', 'nombre': 'Nemo'};
  }
}
