import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // اختبار بسيط للتأكد من إمكانية إنشاء MaterialApp
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('ar', 'EG'),
        home: Scaffold(
          body: Center(
            child: Text('سوبر ماركت'),
          ),
        ),
      ),
    );

    expect(find.text('سوبر ماركت'), findsOneWidget);
  });
}
