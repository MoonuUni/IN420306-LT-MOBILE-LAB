import 'package:flutter_test/flutter_test.dart';
import 'package:lab6_firebase_users/models/user_model.dart';

void main() {
  test('UserModel map round-trip and defaults', () {
    const user = UserModel(
      id: 'uid1',
      fullName: 'Nguyễn Văn A',
      email: 'a@example.com',
      phone: '0901234567',
      createdAt: '2026-12-19T02:00:00.000Z',
    );
    expect(user.role, UserRole.user);
    expect(user.status, UserStatus.active);

    final copy = UserModel.fromMap('uid1', user.toMap());
    expect(copy.fullName, user.fullName);
    expect(copy.isAdmin, isFalse);
    expect(copy.isBlocked, isFalse);
  });

  test('fromMap falls back to defaults on missing fields', () {
    final user = UserModel.fromMap('x', {'email': 'x@y.com'});
    expect(user.role, UserRole.user);
    expect(user.status, UserStatus.active);
    expect(user.fullName, '');
  });
}
