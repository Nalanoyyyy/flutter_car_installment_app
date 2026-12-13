import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_car_installment_app/main.dart';

void main() {
  testWidgets('Splash screen renders properly', (WidgetTester tester) async {
    await tester.pumpWidget(const CarInstallmentApp());
    expect(find.text('คำนวณงวดรถ'), findsOneWidget);
  });
}