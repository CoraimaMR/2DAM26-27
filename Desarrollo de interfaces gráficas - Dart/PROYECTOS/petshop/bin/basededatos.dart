import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/models/mascota.dart';

var supabase = DatabaseConfig.client;

Future<void> insertMascota() async {
  await supabase.from('mascotas').insert({
    'nombre': 'Glu',
    'especie': 'Medusa',
    'edad': 4,
    'precio': 999.999,
    'disponible': true,
  });
}

Future<void>actualizarMascota() async{
  await supabase.from('mascotas')
  .update({"disponible":false,}).eq('id', 5);
}

Future<void>eliminarMascota(int id) async{
 var identificador = await supabase.from('mascotas').select('id').eq('id', id);
 if(identificador.isEmpty){
    print("No se encuentra mascota con id: $id");
 }else{
  await supabase.from('mascotas').delete().eq('id',id);
 }
}

Future<void>listarMacostas() async{
  final mascotas = await supabase.from('mascotas').select();
  print(mascotas);
}

// Future<List<Mascota>>obtenerMascota() async{
//   final datos = await supabase.from('mascotas').select().limit(10);
//   return datos.map<Mascota>((m){
//     return Mascota(m["id"],m["nombre"],m["especie"], m["edad"], (m["precio"] as num).toDouble(), true, null);
//   }).toList();
// }

Future<List<Mascota>> obtenerMascota() async {
  final datos = await supabase.from('mascotas').select().limit(10);
  return datos.map<Mascota>((m) {
    return Mascota(
      m["id"],
      m["nombre"],
      m["especie"],
      m["edad"],
      (m["precio"] as num).toDouble(),
      m["disponible"] as bool,
      null,
      null,
    );
  }).toList();
}

void main() async {
try{
  await actualizarMascota();
  await insertMascota();
  await eliminarMascota(5);
  }catch(e){
    print("Error: $e");
  }

  // Comprobación funcionamiento BBDD
  await listarMacostas();
}
