import 'package:flutter_test/flutter_test.dart';
import 'package:abpu5/main.dart'; // <--- IMPORTANTE: Importa el main

void main() {
  testWidgets('MichiDex smoke test', (WidgetTester tester) async {
    // Carga la aplicación MichiDexApp
    await tester.pumpWidget(const MichiDexApp());

    // Verifica que al menos aparezca el título "MichiDex" en la AppBar
    expect(find.text('MichiDex'), findsAtLeast(1));
    
    // Verifica que no existan textos del contador viejo
    expect(find.text('0'), findsNothing);
  });
}