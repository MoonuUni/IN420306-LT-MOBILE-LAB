class UserModel {
  final String id;
  final String name;
  final String email;
  final int age;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
  });

  /// Converts to a row for the Users table.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'age': age,
    };
  }

  /// Builds a model from a database row (or any JSON-like map).
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      age: (json['age'] as num?)?.toInt() ?? 0,
    );
  }

  UserModel copyWith({String? name, String? email, int? age}) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      age: age ?? this.age,
    );
  }
}
