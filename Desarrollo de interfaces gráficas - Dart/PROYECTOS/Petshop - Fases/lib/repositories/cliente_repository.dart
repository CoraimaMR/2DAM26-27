import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/models/cliente.dart';

class ClienteRepository {
  static Future<List<Cliente>> getAll() async {
    final datos = await DatabaseConfig.client.from('clientes').select();

    return datos.map<Cliente>((dato) {
      return Cliente(
        dato['id'] as int,
        dato['nombre'] as String,
        dato['email'] as String,
        dato['telefono'] as String?,
        dato['direccion'] as String?,
      );
    }).toList();
  }
}
