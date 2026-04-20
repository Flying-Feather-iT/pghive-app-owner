import 'dart:convert';
import 'api_url_file.dart';
import 'network_request.dart';

class ApiRequestHelper {
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final body = {'email': email, 'password': password};

      final response = await NetworkRequest.post(ApiUrlFile.login, body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception(
          'Login failed: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String mobile,
    required String gender,
    required String city,
    required String dob,
  }) async {
    try {
      final body = {
        'name': name,
        'email': email,
        'password': password,
        'mobile': mobile,
        'gender': gender,
        'city': city,
        'dob': dob,
      };

      final response = await NetworkRequest.post(ApiUrlFile.register, body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception(
          'Registration failed: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Registration error: $e');
    }
  }
}
