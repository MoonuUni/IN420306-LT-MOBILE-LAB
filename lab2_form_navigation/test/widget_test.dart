import 'package:flutter_test/flutter_test.dart';
import 'package:lab2_form_navigation/main.dart';

void main() {
  testWidgets('Form shows validation errors when empty', (tester) async {
    await tester.pumpWidget(const MyApp());
    final submit = find.text('Gửi thông tin');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pump();
    expect(find.text('Vui lòng nhập Họ'), findsOneWidget);
    expect(find.text('Vui lòng chọn ngày sinh'), findsOneWidget);
  });
}
