import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/models/mascota.dart';

class MascotasRepository {
  static final supabase = DatabaseConfig.client;

 static Future<void> insertarMascota(Mascota m) async {
    await supabase.from('mascotas').insert({
      'nombre': m.nombre,
      'especie': m.especie,
      'edad': m.edad,
      'precio': m.precio,
      'disponible': m.disponible,
    });
  
  }

  // static Future<List<Mascota>> obtenerListadoMascota(int limite) async {
  //   final datos = await supabase.from('mascotas').select().limit(limite);

  //   return datos.map<Mascota>((m){
  //     return Mascota(m["id"], m["nombre"], m["especie"], m["edad"],(m["precio"] as num).toDouble(), (m["disponible"]as bool), m["observaciones"]);
  //   }).toList();
  // }

  static Future<List<Mascota>> obtenerListadoMascota(int limite) async {
    final datos = await supabase.from('mascotas').select().limit(limite);

    return datos.map<Mascota>((m) {
      return Mascota(
        m["id"],
        m["nombre"],
        m["especie"],
        m["edad"],
        (m["precio"] as num).toDouble(),
        m["disponible"] as bool,
        m["observaciones"],
        m["imagen"],
      );
    }).toList();
  }

  static Future<void> actualizarPrecio(double precio, int id) async {
    await supabase.from('mascotas').update({'precio': precio}).eq('id', id);
  }

  static Future<void> eliminarMascota(int id) async {
    await supabase.from('mascotas').delete().eq('id', id);
  }
}