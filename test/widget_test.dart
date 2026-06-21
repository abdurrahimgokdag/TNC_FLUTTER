import 'package:flutter_test/flutter_test.dart';
import 'package:gokray_b2b/main.dart';

void main() {
  testWidgets('Ana sayfa yüklenir', (WidgetTester tester) async {
    await tester.pumpWidget(const GokrayApp());
    await tester.pumpAndSettle();

    expect(find.text('Gökray Plastik'), findsOneWidget);
    expect(find.text('PPRC Boru'), findsOneWidget);
  });
}
