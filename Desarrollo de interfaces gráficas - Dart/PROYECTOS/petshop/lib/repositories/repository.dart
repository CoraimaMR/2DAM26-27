import 'package:petshop/models/entidad.dart';

class Repository<T extends Entidad> {
  final List<T> _items = [];

  void add(T item) {
    _items.add(item);
  }

  bool remove(T item) {
    return _items.remove(item);
  }

  bool removeById(int id) {
    final item = findById(id);
    return item == null ? false : remove(item);
  }

  List<T> getAll() {
    return List<T>.unmodifiable(_items);
  }

  T? findById(int id) {
    try {
      return _items.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }
}

T primero<T>(List<T> datos) {
  if (datos.isEmpty) {
    throw ArgumentError('La lista no puede estar vacia');
  }
  return datos.first;
}
