import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/models/mascota.dart';

class MascotaRepository {
  static Future<List<Mascota>> getAll({int limite = 1000}) async {
    final datos = await DatabaseConfig.client
        .from('mascotas')
        .select()
        .limit(limite);

    return datos.map<Mascota>((dato) {
      final precio = dato['precio'];
      return Mascota(
        dato['id'] as int,
        dato['nombre'] as String,
        dato['especie'] as String? ?? 'Sin especie',
        dato['edad'] as int? ?? 0,
        (precio is num ? precio : 0).toDouble(),
        dato['disponible'] as bool? ?? true,
        dato['descuento'] is num ? (dato['descuento'] as num).toInt() : null,
        dato['observaciones'] as String?,
      );
    }).toList();
  }

  static Future<void> create(Mascota mascota) async {
    await DatabaseConfig.client.from('mascotas').insert({
      'nombre': mascota.nombre,
      'especie': mascota.especie,
      'edad': mascota.edad,
      'precio': mascota.precio,
      'disponible': mascota.disponible,
    });
  }

  static Future<void> update(int id, double precio) async {
    await DatabaseConfig.client
        .from('mascotas')
        .update({'precio': precio})
        .eq('id', id);
  }

  static Future<void> delete(int id) async {
    await DatabaseConfig.client.from('mascotas').delete().eq('id', id);
  }
}
