import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/models/cliente.dart';
import 'package:petshop/models/mascota.dart';
import 'package:petshop/models/pedido.dart';

class PedidoRepository {
  static Future<List<Pedido>> getAll() async {
    final datos = await DatabaseConfig.client.from('pedidos').select();

    return datos.map<Pedido>((dato) {
      final cliente = Cliente(
        dato['cliente_id'] as int? ?? 0,
        dato['cliente_nombre'] as String? ?? 'Sin nombre',
        dato['cliente_email'] as String? ?? 'Sin email',
        null,
        null,
      );
      final mascota = Mascota(
        dato['mascota_id'] as int? ?? 0,
        dato['mascota_nombre'] as String? ?? 'Sin mascota',
        dato['mascota_especie'] as String? ?? 'Sin especie',
        0,
        0,
        true,
      );
      return Pedido(
        dato['id'] as int,
        cliente,
        mascota,
        dato['comentario'] as String?,
        dato['fecha_entrega'] == null
            ? null
            : DateTime.tryParse(dato['fecha_entrega'] as String),
      );
    }).toList();
  }
}
