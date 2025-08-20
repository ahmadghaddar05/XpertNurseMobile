import 'dart:convert';

class AppUser {
  final String id;
  String name;
  String email;
  String? phone;
  String gender; // "male" | "female"
  String passwordHash;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.gender,
    required this.passwordHash,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email.toLowerCase(),
      'phone': phone,
      'gender': gender,
      'passwordHash': passwordHash,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
      gender: map['gender'],
      passwordHash: map['passwordHash'],
    );
  }

  String toJson() => jsonEncode(toMap());

  factory AppUser.fromJson(String source) =>
      AppUser.fromMap(jsonDecode(source));
}
