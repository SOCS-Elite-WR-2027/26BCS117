import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('HomeSitter app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const HomeSitterApp());
    expect(find.text('HomeSitter'), findsWidgets);
  });
}
