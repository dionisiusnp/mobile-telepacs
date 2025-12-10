import 'package:http/http.dart' as http;
import 'dart:convert';
import '../model/login_response_model.dart';
import '../model/user_model.dart';
import '../util/auth.dart';
import '../util/config.dart';

class UserApi {
  static final String _baseUrl = Config().baseUrl;

  static Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: json.encode({'email': email, 'password': password}),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final loginResponse = loginResponseFromJson(response.body);

        // Save token and user data
        if (loginResponse.token != null) {
          await Auth.saveToken(loginResponse.token!);
        }

        if (loginResponse.user?.id != null) {
          await Auth.saveUserid(loginResponse.user!.id!);
          await Auth.saveUserData(loginResponse.user!);
        }

        return loginResponse;
      } else if (response.statusCode == 401) {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Invalid credentials');
      } else if (response.statusCode == 422) {
        final errorData = json.decode(response.body);
        final errors = errorData['errors'];
        if (errors != null) {
          String errorMessage = '';
          errors.forEach((key, value) {
            errorMessage += '${value[0]}\n';
          });
          throw Exception(errorMessage.trim());
        }
        throw Exception('Validation error');
      } else {
        final errorData = json.decode(response.body);
        throw Exception(
            errorData['message'] ?? 'Login failed (${response.statusCode})');
      }
    } on http.ClientException catch (e) {
      throw Exception('Connection error: ${e.message}');
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  static Future<User> getCurrentUser() async {
    try {
      final headers = await Auth.getHeaders();
      final response = await http
          .get(
            Uri.parse('$_baseUrl/user'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return User.fromJson(json.decode(response.body));
      } else if (response.statusCode == 401) {
        throw Exception('Session expired. Please login again.');
      } else {
        throw Exception('Failed to get user data (${response.statusCode})');
      }
    } on http.ClientException catch (e) {
      throw Exception('Connection error: ${e.message}');
    } catch (e) {
      throw Exception('Get user error: $e');
    }
  }

  static Future<void> logout() async {
    try {
      final headers = await Auth.getHeaders();
      await http
          .post(
            Uri.parse('$_baseUrl/logout'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      // Clear local data
      await Auth.clearAuthData();
    } catch (e) {
      // Even if API call fails, clear local data
      await Auth.clearAuthData();
    }
  }
}
