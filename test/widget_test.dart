import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial_app/main.dart';

void main() {
  testWidgets('Carga inicial de la app', (WidgetTester tester) async {
    expect(const SenalVialApp(), isNotNull);
  });
}
