import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_rest_api/main.dart';
import 'package:lab4_rest_api/screens/login_screen.dart';

void main() {
  test('validateEmail', () {
    expect(validateEmail(''), isNotNull);
    expect(validateEmail('abc'), isNotNull);
    expect(validateEmail('a@b.com'), isNull);
  });

  testWidgets('Login screen shows validation errors', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.pump();
    expect(find.text('Vui lòng nhập email'), findsOneWidget);
  });
}
