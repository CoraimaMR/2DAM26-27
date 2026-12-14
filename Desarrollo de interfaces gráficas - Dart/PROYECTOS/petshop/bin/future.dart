import 'dart:isolate';
import 'package:petshop/repositories/mascotas_repository.dart';

Future<String>holamundo() async{
  return "Hola Mundo!";
}

Future<void>isol() async{
   final suma = await Isolate.run((){
    return 2+2;
   });

   print(suma);
}

void main() async{
  final puertoDeEntrada = ReceivePort();

  puertoDeEntrada.listen((mensajito){
    print(mensajito);
  });

  void mandarMensaje(SendPort puertoDeEnvio){
    puertoDeEnvio.send('Olga ya ha hecho bastante este trimestre, no se termina 🙃');
  }

  await Isolate.spawn(mandarMensaje, puertoDeEntrada.sendPort);

  //CONCURRENCIA
  print(isol());

  final inicio = DateTime.now();
  final resultados = await Future.wait([

    MascotasRepository.obtenerListadoMascota(50),
    //ClienteRepository.obtenerListadoClientes(10),
    //PedidoRepository.obtenerListaPedidos(10),
  ]);

  final fin = DateTime.now();
  print(fin.difference(inicio));
  print(isol());
  print( await holamundo());
}
