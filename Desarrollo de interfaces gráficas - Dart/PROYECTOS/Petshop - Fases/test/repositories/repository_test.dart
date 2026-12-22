import 'package:petshop/models/entidad.dart';
import 'package:petshop/repositories/repository.dart';
import 'package:test/test.dart';

class PruebaEntidad extends Entidad {
  PruebaEntidad(super.id);
}

void main() {
  late Repository<PruebaEntidad> repository;

  setUp(() {
    repository = Repository<PruebaEntidad>();
  });

  test('añade y busca por ID', () {
    repository.add(PruebaEntidad(1));
    expect(repository.findById(1), isNotNull);
  });

  test('elimina por ID', () {
    repository.add(PruebaEntidad(1));
    expect(repository.removeById(1), isTrue);
    expect(repository.getAll(), isEmpty);
  });

  test('busca un ID inexistente', () {
    expect(repository.findById(99), isNull);
  });
}
