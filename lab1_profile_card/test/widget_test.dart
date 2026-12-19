import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/main.dart';

void main() {
  testWidgets('Profile card renders basic info', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Hồ sơ cá nhân'), findsOneWidget);
    expect(find.byType(ProfileCard), findsOneWidget);
  });
}
