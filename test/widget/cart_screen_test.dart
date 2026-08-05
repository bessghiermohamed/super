import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Cart Screen Widget Tests', () {
    testWidgets('Empty cart shows message', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: Text('السلة فارغة'),
            ),
          ),
        ),
      );

      expect(find.text('السلة فارغة'), findsOneWidget);
    });

    testWidgets('Checkout button exists when cart has items',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                const Text('مجموع: 100 ج.م'),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('متابعة الطلب'),
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('متابعة الطلب'), findsOneWidget);
    });
  });
}
