// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:humanager/main.dart';

void main() {
  testWidgets('HuMaNagerApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const HuMaNagerApp());

    expect(find.text('HuMaNager - Anatomical Explorer'), findsOneWidget);
  });
}
