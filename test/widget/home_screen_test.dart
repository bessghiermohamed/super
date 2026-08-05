import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Widget Tests - Basic', () {
    testWidgets('App smoke test', (WidgetTester tester) async {
      // اختبار بسيط للتأكد من إمكانية إنشاء Widgets أساسية
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Text('Test'),
          ),
        ),
      );

      expect(find.text('Test'), findsOneWidget);
    });

    testWidgets('ElevatedButton exists', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ElevatedButton(
              onPressed: () {},
              child: const Text('اضغط هنا'),
            ),
          ),
        ),
      );

      expect(find.text('اضغط هنا'), findsOneWidget);
    });
  });
}
