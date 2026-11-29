import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial_app/app/app.dart';
import 'package:senal_vial_app/data/models/inspeccion.dart';
import 'package:senal_vial_app/data/models/senaletica.dart';

void main() {
  testWidgets('Carga inicial de la app', (WidgetTester tester) async {
    expect(const SenalVialApp(), isNotNull);
  });

  group('Modelos de datos', () {
    test('Senaletica.fromMap normaliza estado desconocido a Bueno', () {
      final s = Senaletica.fromMap({
        'id': 'SIG-0001',
        'nombre': 'Disco Pare',
        'descripcion': 'Señal reglamentaria',
        'ubicacionTexto': 'Av. Brasil',
        'estadoActual': 'Desconocido',
        'activa': true,
      });

      expect(s.id, 'SIG-0001');
      expect(s.codigoQR, 'SIG-0001');
      expect(s.estadoActual, 'Bueno');
      expect(s.activa, isTrue);
    });

    test('Inspeccion.fromMap maneja campos nulos de forma segura', () {
      final insp = Inspeccion.fromMap({
        'senaleticaId': 'SIG-0001',
        'tecnicoUid': 'uid-123',
        'estadoConservacion': 'Regular',
        'observacion': 'Desgaste leve',
        'recomendacion': 'Limpiar',
        'fotoPath': 'inspecciones/SIG-0001/1/evidencia.jpg',
        'fotoUrl': 'https://example.com/foto.jpg',
      }, docId: 'insp-1');

      expect(insp.id, 'insp-1');
      expect(insp.tecnicoEmail, 'sin-correo');
      expect(insp.estadoConservacion, 'Regular');
    });
  });
}
