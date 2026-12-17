import 'package:petshop/models/entidad.dart';
import 'package:petshop/services/venta_service.dart';

class Mascota extends Entidad {

  // Atributos privados
  String _nombre;
  String _especie;
  int _edad;
  double _precio;
  bool _disponible;
  int? _descuento = 10;
  String? _observaciones;

  // Constructores
  
  Mascota(
    super.id,
    this._nombre,
    this._especie,
    this._edad,
    this._precio,
    this._disponible,
    this._descuento,
    this._observaciones
  );
  
  Mascota.vacio(super.id) : _nombre = '', _especie = '', _edad = 0, _precio = 0.0, _disponible = false, _descuento = null, _observaciones = null;

  //Getters
  int get id => super.id;
  String get nombre => _nombre;
  String get especie => _especie;
  int get edad => _edad;
  double get precio => _precio;
  bool get disponible => _disponible;
  int? get getDescuento => _descuento;
  String? get getObservaciones => _observaciones;

  //Setters
  set id(int valor) {if (valor > 0) super.id = valor;}
  set nombre(String valor) {if (valor.isNotEmpty) _nombre = valor;}
  set especie(String valor) {if (valor.isNotEmpty) _especie = valor;}
  set edad(int valor) {if (valor >= 0) _edad = valor;}
  set precio(double valor) {if (valor >= 0) _precio = valor;}
  set disponible(bool valor) {_disponible = valor;}
  set descuento(int valor) {_descuento = valor;}
  set observaciones(String valor) {_observaciones = valor;}

  // Métodos
    void mostrarInformacion(){
      print(
        '$_nombre ($_especie) - $_edad años - $_precio € - ${_observaciones ?? 'Sin observaciones'} '
      );
    }

    void generarTicket() {
      final ventaService = VentaService();
      print('''
\n===== TICKET =====
Mascota: $nombre
Precio original: $precio €
Descuento: $_descuento %
Precio final: ${ventaService.calcularDescuento(precio)} €
==================''');
    }
    
    @override
    String toString(){
      return '$_nombre ($_especie)${_observaciones == null ? '' : ' - $_observaciones'}';
    }
}