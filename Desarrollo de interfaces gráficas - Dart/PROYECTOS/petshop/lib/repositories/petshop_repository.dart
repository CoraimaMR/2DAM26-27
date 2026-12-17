import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/models/mascota.dart';
import 'package:petshop/repositories/mascotas_repository.dart';

class PetShopRepository {
  static Future<(List<Mascota>, List<dynamic>, List<dynamic>)>
  cargarDatosConcurrentemente() async {
    final resultados = await Future.wait<List<dynamic>>([
      MascotasRepository.obtenerListadoMascota(1000),
      _obtenerClientes(),
      _obtenerPedidos(),
    ]);

    return (resultados[0].cast<Mascota>(), resultados[1], resultados[2]);
  }

  static Future<List<dynamic>> _obtenerClientes() async {
    return DatabaseConfig.client.from('clientes').select();
  }

  static Future<List<dynamic>> _obtenerPedidos() async {
    return DatabaseConfig.client.from('pedidos').select();
  }
}
