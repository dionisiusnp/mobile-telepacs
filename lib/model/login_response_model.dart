import 'dart:convert';
import 'user_model.dart';

class LoginResponse {
  User? user;
  String? token;

  LoginResponse({
    this.user,
    this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> map) {
    return LoginResponse(
      user: map["user"] != null ? User.fromJson(map["user"]) : null,
      token: map["token"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "user": user?.toJson(),
      "token": token,
    };
  }

  @override
  String toString() {
    return 'LoginResponse{user: $user, token: $token}';
  }
}

LoginResponse loginResponseFromJson(String jsonData) {
  final data = json.decode(jsonData);
  return LoginResponse.fromJson(data);
}

String loginResponseToJson(LoginResponse data) {
  final jsonData = data.toJson();
  return json.encode(jsonData);
}
