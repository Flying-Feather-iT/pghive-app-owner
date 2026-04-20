import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkRequest {
  static Future<http.Response> post(
    String url,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse(url),
            headers: {'accept': '*/*', 'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 10));
      return response;
    } catch (e) {
      throw Exception('Failed to perform network request: $e');
    }
  }

  static Future<http.Response> get(String url) async {
    try {
      final response = await http
          .get(
            Uri.parse(url),
            headers: {'accept': '*/*', 'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));
      return response;
    } catch (e) {
      throw Exception('Failed to perform network request: $e');
    }
  }
}
