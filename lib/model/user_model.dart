import 'dart:convert';

class User {
  int? id;
  String? name;
  String? email;
  DateTime? email_verified_at;
  DateTime? created_at;
  DateTime? updated_at;
  String? nik;
  String? phone;
  int? is_active;

  User({
    this.id,
    this.name,
    this.email,
    this.email_verified_at,
    this.created_at,
    this.updated_at,
    this.nik,
    this.phone,
    this.is_active,
  });

  factory User.fromJson(Map<String, dynamic> map) {
    return User(
      id: map["id"],
      name: map["name"],
      email: map["email"],
      email_verified_at: map["email_verified_at"] != null
          ? DateTime.parse(map["email_verified_at"])
          : null,
      created_at:
          map["created_at"] != null ? DateTime.parse(map["created_at"]) : null,
      updated_at:
          map["updated_at"] != null ? DateTime.parse(map["updated_at"]) : null,
      nik: map["nik"],
      phone: map["phone"],
      is_active: map["is_active"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "email_verified_at": email_verified_at?.toIso8601String(),
      "created_at": created_at?.toIso8601String(),
      "updated_at": updated_at?.toIso8601String(),
      "nik": nik,
      "phone": phone,
      "is_active": is_active,
    };
  }

  @override
  String toString() {
    return 'User{id: $id, name: $name, email: $email, email_verified_at: $email_verified_at, created_at: $created_at, updated_at: $updated_at, nik: $nik, phone: $phone, is_active: $is_active}';
  }
}

List<User> UserFromJson(String jsonData) {
  final data = json.decode(jsonData);
  return List<User>.from((data as List).map((item) => User.fromJson(item)));
}

String userToJson(User data) {
  final jsonData = data.toJson();
  return json.encode(jsonData);
}
