import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_url_file.dart';

class NetworkRequest {
  static String _getFullUrl(String url) {
    if (url.startsWith('http')) {
      return url;
    }
    // Ensure baseUrl doesn't end with / and url starts with /
    final base = ApiUrlFile.baseUrl.endsWith('/')
        ? ApiUrlFile.baseUrl.substring(0, ApiUrlFile.baseUrl.length - 1)
        : ApiUrlFile.baseUrl;
    final path = url.startsWith('/') ? url : '/$url';
    return '$base$path';
  }

  static Future<http.Response> post(
    String url,
    Map<String, dynamic> body,
  ) async {
    try {
      final fullUrl = _getFullUrl(url);
      final response = await http
          .post(
            Uri.parse(fullUrl),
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
      final fullUrl = _getFullUrl(url);
      final response = await http
          .get(
            Uri.parse(fullUrl),
            headers: {'accept': '*/*', 'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));
      return response;
    } catch (e) {
      throw Exception('Failed to perform network request: $e');
    }
  }
}
