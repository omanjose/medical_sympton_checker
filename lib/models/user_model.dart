class UserModel {
  final int? id;
  final String email;
  final String password;
  final String fullName;
  final int age;
  final String gender;
  final DateTime createdAt;

  UserModel({
    this.id,
    required this.email,
    required this.password,
    required this.fullName,
    required this.age,
    required this.gender,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'full_name': fullName,
      'age': age,
      'gender': gender,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      email: map['email'],
      password: map['password'],
      fullName: map['full_name'],
      age: map['age'],
      gender: map['gender'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  UserModel copyWith({
    int? id,
    String? email,
    String? password,
    String? fullName,
    int? age,
    String? gender,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      fullName: fullName ?? this.fullName,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
