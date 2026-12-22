import 'package:flutter_test/flutter_test.dart';
import 'package:lab5_sqlite_crud/models/user_model.dart';

void main() {
  test('UserModel map round-trip', () {
    const user = UserModel(id: 'abc', name: 'An', email: 'an@x.com', age: 20);
    final copy = UserModel.fromJson(user.toMap());
    expect(copy.id, user.id);
    expect(copy.name, user.name);
    expect(copy.email, user.email);
    expect(copy.age, user.age);
  });
}
