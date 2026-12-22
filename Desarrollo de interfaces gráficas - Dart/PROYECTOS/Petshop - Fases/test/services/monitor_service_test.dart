import 'package:petshop/services/monitor_service.dart';
import 'package:test/test.dart';

void main() {
  test('el monitor emite eventos', () async {
    final eventos = await MonitorService().mascotasStream().toList();
    expect(eventos, isNotEmpty);
  });
}
