import 'dart:io';
import 'dart:isolate';
import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/extensions/extension.dart';
import 'package:petshop/models/animal.dart';
import 'package:petshop/models/ave.dart';
import 'package:petshop/models/caja.dart';
import 'package:petshop/models/catalogo.dart';
import 'package:petshop/models/cliente.dart';
import 'package:petshop/models/conejo.dart';
import 'package:petshop/models/gato.dart';
import 'package:petshop/models/iterable.dart';
import 'package:petshop/models/mascota.dart';
import 'package:petshop/models/par.dart';
import 'package:petshop/models/pedido.dart';
import 'package:petshop/models/perro.dart';
import 'package:petshop/models/pez.dart';
import 'package:petshop/repositories/mascotas_repository.dart';
import 'package:petshop/repositories/petshop_repository.dart';
import 'package:petshop/repositories/repository.dart';
import 'package:petshop/services/estadisticas_service.dart';
import 'package:petshop/services/venta_service.dart';

void main() async {
  print('\n=========== FASE 00: SUPABASE ===========');

  try {
    var supabase = DatabaseConfig.client;
    final mascotas = await supabase.from('mascotas').select();
    // print('Filas recibidas: ${mascotas.length} -> $mascotas');

    print('=== MASCOTAS DISPONIBLES ===');
    for (final mascota in mascotas) {
      print('${mascota['nombre']} - ${mascota['especie']}');
    }
  } catch (error) {
    print('Error al consultar Supabase: $error');
  }

  print('\n=========== FASE 01: POO ===========');

  final listaMascotas = [
    Mascota(1, 'Toby', 'Perro', 2, 500, true, null, null),
    Mascota(2, 'Luna', 'Gato', 1, 300, true, null, null),
    Mascota(3, 'Nemo', 'Pez', 1, 25, true, null, null),
    Mascota(4, 'Piolín', 'Ave', 1, 120, true, null, null),
  ];

  for (final mascota in listaMascotas) {
    mascota.mostrarInformacion();
  }

  final cliente = Cliente(1, 'Ana López', 'ana@email.com', null, null);
  final pedido = Pedido(
    1,
    cliente,
    listaMascotas[0],
    null,
    DateTime(2026, 11, 6),
  );
  pedido.mostrarResumen();

  print('\n=========== FASE 02: FUNCIONES ===========');

  final ventaService = VentaService();

  print('Compras < 50€: ${ventaService.calcularEnvio(35)}'); // 5,00 €
  print('Compras >= 50€: ${ventaService.calcularEnvio(50)}'); // Gratis

  for (final mascota in listaMascotas) {
    print('\nNombre: ${mascota.nombre}');
    print('Precio original: ${mascota.precio} €');
    print(
      'Precio con 10% descuento: ${ventaService.calcularDescuento(mascota.precio)} €',
    );
    print(
      'Precio con IVA: ${ventaService.calcularPrecioConIVA(mascota.precio)} €',
    );
  }

  listaMascotas[0].generarTicket();

  print('\n=========== FASE 03: HERENCIA ===========');

  final List<Animal> listaAnimales = [
    Perro('Toby', 2),
    Gato('Luna', 1),
    Ave('Piolín', 1),
    Pez('Nemo', 1),
    Conejo('Bugs', 2),
  ];

  stdout.write('Sonido del conejo: ');
  listaAnimales[4].emitirSonido();

  for (final animal in listaAnimales) {
    print('\nNombre: ${animal.nombre}');
    print('Edad: ${animal.edad} años');
    stdout.write('Sonido: ');
    animal.emitirSonido();
  }

  listaAnimales[0].presentar();

  print('\n=========== FASE 04: COLECCIONES ===========');

  final List<Mascota> inventario = [
    Mascota(1, 'Toby', 'Perro', 2, 500, true, null, null),
    Mascota(2, 'Luna', 'Gato', 1, 300, true, null, null),
    Mascota(3, 'Nemo', 'Pez', 1, 25, true, null, null),
    Mascota(4, 'Piolín', 'Ave', 1, 120, true, null, null),
  ];

  for (final mascota in inventario) {
    mascota.mostrarInformacion();
  }

  final Set<String> categorias = inventario
      .map((mascota) => mascota.especie)
      .toSet();
  final Map<String, int> stock = {
    'Pienso': 50,
    'Correa': 15,
    'Jaula': 10,
    'Juguete': 30,
  };

  print('\nCategorías: $categorias');
  print('\nStock inferior a 20 unidades:');
  stock.forEach((producto, cantidad) {
    if (cantidad < 20) {
      print('$producto -> $cantidad');
    }
  });

  final total = inventario.fold<double>(
    0,
    (acumulado, mascota) => acumulado + mascota.precio,
  );
  print('\nValor total del inventario: ${total.toStringAsFixed(2)} €');

  inventario.sort((a, b) => a.precio.compareTo(b.precio));
  print('\nMascotas ordenadas por precio:');
  for (final mascota in inventario) {
    print('${mascota.nombre}: ${mascota.precio} €');
  }

  print('\n=========== FASE 05: NULL SAFETY ===========');

  final clientes = [
    Cliente(1, 'Ana', 'ana@email.com', '600123123', 'Madrid'),
    Cliente(2, 'Luis', 'luis@email.com', '611987654', null),
    Cliente(3, 'Marta', 'marta@email.com', null, null),
  ];

  for (final cliente in clientes) {
    cliente.mostrarInformacion();
  }

  final mascotasNulas = [
    Mascota(1, 'Toby', 'Perro', 2, 500, true, null, 'Vacunado'),
    Mascota(2, 'Luna', 'Gato', 1, 300, true, null, null),
  ];

  print('');
  for (final mascota in mascotasNulas) {
    mascota.mostrarInformacion();
  }

  pedido.mostrarResumen();

  print('\n=========== FASE 06: EXTENSIONS ===========');
  print('Ocultar email de cliente: ${cliente.email.ocultarEmail()}');

  print('\n===== CATÁLOGO =====');
  for (final mascota in listaMascotas) {
    print(mascota.resumen());
  }

  print('\n=========== FASE 07: GENERICS ===========');
  final Repository<Mascota> mascotasRepository = Repository<Mascota>();
  for (final mascota in listaMascotas) {
    mascotasRepository.add(mascota);
  }

  final Repository<Cliente> clientesRepository = Repository<Cliente>();
  for (final cliente in clientes) {
    clientesRepository.add(cliente);
  }

  final Repository<Pedido> pedidosRepository = Repository<Pedido>();
  pedidosRepository.add(pedido);

  print('Mascotas en el repositorio:');
  for (final mascota in mascotasRepository.getAll()) {
    print(mascota);
  }

  print('\nClientes en el repositorio:');
  for (final cliente in clientesRepository.getAll()) {
    print(cliente);
  }

  print('\nPedidos en el repositorio:');
  for (final pedidoGuardado in pedidosRepository.getAll()) {
    print(pedidoGuardado);
  }

  print(
    '\nMascota encontrada por ID 2: '
    '${mascotasRepository.findById(2)?.nombre ?? 'No encontrada'}',
  );
  print(
    'Cliente encontrado por ID 1: '
    '${clientesRepository.findById(1)?.nombre ?? 'No encontrado'}',
  );
  print(
    'Pedido encontrado por ID 1: '
    '${pedidosRepository.findById(1)?.toString() ?? 'No encontrado'}',
  );

  final Caja<String> cajaTexto = Caja<String>('Hola');
  final Caja<int> cajaNumero = Caja<int>(10);
  print('\nCaja<String>: ${cajaTexto.obtener()}');
  print('Caja<int>: ${cajaNumero.obtener()}');
  print('Primero: ${primero<String>(['A', 'B', 'C'])}');

  final Par<String, int> producto = Par<String, int>('Pienso', 50);
  print('Par: ${producto.clave} -> ${producto.valor}');

  final Catalogo<Mascota> catalogoMascotas = Catalogo<Mascota>();
  catalogoMascotas.agregar(listaMascotas[0]);
  print('Catalogo genérico: ${catalogoMascotas.elementos}');

  mascotasRepository.removeById(3);
  print(
    'Mascotas después de removeById(3): '
    '${mascotasRepository.getAll().length}',
  );

  print('\n=========== FASE 08: GENERATORS ===========');
  print('Catálogo completo:');
  for (final mascota in catalogoCompleto(listaMascotas)) {
    print('${mascota.nombre} (${mascota.especie})');
  }

  print('\nMascotas disponibles:');
  for (final mascota in mascotasDisponibles(listaMascotas)) {
    print(mascota.nombre);
  }

  print('\nMascotas premium (más de 300 €):');
  for (final mascota in mascotasPremium(listaMascotas)) {
    print('${mascota.nombre}: ${mascota.precio} €');
  }

  print('\nInforme de precios:');
  for (final linea in informePrecios(listaMascotas)) {
    print(linea);
  }

  print('\nInforme de clientes:');
  for (final linea in informeClientes(clientes)) {
    print(linea);
  }

  print('\nInforme de pedidos:');
  for (final linea in informePedidos([pedido])) {
    print(linea);
  }

  print('\nVentas en tiempo real:');
  await for (final venta in ventasTiempoReal()) {
    print(venta);
  }

  print('\n=========== FASE 09: ASINCRONÍA ===========');
  print(
    'CRUD de mascotas disponible en MascotasRepository; '
    'no se ejecutan escrituras automáticamente.',
  );
  try {
    final (mascotasSupabase, clientesSupabase, pedidosSupabase) =
        await PetShopRepository.cargarDatosConcurrentemente();
    print(
      'Datos cargados en paralelo: ${mascotasSupabase.length} mascotas, '
      '${clientesSupabase.length} clientes y ${pedidosSupabase.length} pedidos.',
    );
  } catch (error) {
    print('Error al cargar los datos de Supabase en paralelo: $error');
  }

  print('\n=========== FASE 10: REPOSITORY ASÍNCRONO ===========');
  print(
    'MascotasRepository ya ofrece insertarMascota(), '
    'obtenerListadoMascota(), actualizarPrecio() y eliminarMascota(). '
    'Las operaciones de escritura no se ejecutan automáticamente.',
  );
  try {
    final mascotasDesdeRepository =
        await MascotasRepository.obtenerListadoMascota(1000);
    print(
      'Mascotas obtenidas mediante MascotasRepository: '
      '${mascotasDesdeRepository.length}',
    );
  } catch (error) {
    print('Error al obtener mascotas desde MascotasRepository: $error');
  }

  print('\n=========== FASE 11: ISOLATES Y ESTADÍSTICAS ===========');
  final estadisticasService = EstadisticasService();
  final resultadosEstadisticas = await Future.wait([
    estadisticasService.calcularValorTotal(listaMascotas),
    estadisticasService.calcularPrecioMedio(listaMascotas),
    estadisticasService.calcularStockTotal([10, 20, 30, 40]),
  ]);
  print('Valor total del catálogo: ${resultadosEstadisticas[0]} €');
  print('Precio medio: ${resultadosEstadisticas[1]} €');
  print('Stock total: ${resultadosEstadisticas[2]}');

  final estadisticasMillon = await estadisticasService
      .calcularEstadisticasMillonMascotas();
  print('Estadísticas de 1.000.000 mascotas: $estadisticasMillon');

  final puertoDeEntrada = ReceivePort();
  final mensajeDeProgreso = puertoDeEntrada.first;
  await Isolate.spawn(enviarMensajeDeProgreso, puertoDeEntrada.sendPort);
  print(await mensajeDeProgreso);
  puertoDeEntrada.close();
}
