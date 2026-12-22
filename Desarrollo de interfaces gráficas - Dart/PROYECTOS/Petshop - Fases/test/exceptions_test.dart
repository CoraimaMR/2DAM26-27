import 'package:petshop/repositories/repository.dart';
import 'package:test/test.dart';

void main() {
  test('lanza ArgumentError si la lista está vacía', () {
    expect(() => primero(<int>[]), throwsArgumentError);
  });
}
