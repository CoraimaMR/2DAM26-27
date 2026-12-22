import 'package:petshop/database/supabase_client.dart';
import 'package:test/test.dart';

void main() {
  test('DatabaseConfig tiene una URL y una clave configuradas', () {
    expect(DatabaseConfig.url, isNotEmpty);
    expect(DatabaseConfig.anonKey, isNotEmpty);
  });
}
