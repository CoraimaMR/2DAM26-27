import 'package:petshop/extensions/fecha_extension.dart';
import 'package:petshop/models/entidad.dart';

import 'cliente.dart';
import 'mascota.dart';

class Pedido extends Entidad {
  // Atributos privados
  Cliente _cliente;
  Mascota _mascota;
  String? _comentario;
  DateTime? _fecha;

  // Constructor
  Pedido(super.id, this._cliente, this._mascota, this._comentario, this._fecha);

  // Getters
  Cliente get cliente => _cliente;
  Mascota get mascota => _mascota;
  DateTime? get fecha => _fecha;
  String? get comentario => _comentario;

  // Setters
  set cliente(Cliente valor) {
    _cliente = valor;
  }

  set mascota(Mascota valor) {
    _mascota = valor;
  }

  set fecha(DateTime? valor) {
    _fecha = valor;
  }

  set comentario(String? valor) {
    _comentario = valor;
  }

  // Métodos
  @override
  String toString() {
    return '${_cliente.toString()} compra $_mascota';
  }

  void mostrarResumen() {
    print('''
\n===== PEDIDO $id =====
Cliente: $_cliente
Mascota: $_mascota
Precio: ${_mascota.precio} €
Comentario: ${_comentario ?? 'Sin comentarios'}
Fecha: ${_fecha?.formatoSimple() ?? 'No especificada'}''');
  }
}
