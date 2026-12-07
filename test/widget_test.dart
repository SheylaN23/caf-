import 'package:flutter_test/flutter_test.dart';
import 'package:cafe/main.dart';

void main() {
  testWidgets('Carga Cafe Express', (WidgetTester tester) async {
    await tester.pumpWidget(const AppCafe());
    expect(find.text('Café Express'), findsOneWidget);
  });
}