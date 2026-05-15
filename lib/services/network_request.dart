import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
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

  static void _logRequest(String method, String url, Map<String, String> headers, [dynamic body]) {
    if (kDebugMode) {
      debugPrint('🚀 [NETWORK REQUEST] $method $url');
      debugPrint('📅 Headers: $headers');
      if (body != null) {
        debugPrint('📦 Body: ${jsonEncode(body)}');
      }
    }
  }

  static void _logResponse(String method, String url, http.Response response) {
    if (kDebugMode) {
      final statusColor = response.statusCode >= 200 && response.statusCode < 300 ? '✅' : '❌';
      debugPrint('$statusColor [NETWORK RESPONSE] $method $url');
      debugPrint('📊 Status: ${response.statusCode}');
      // Using print instead of debugPrint for body to avoid truncation on large responses
      print('📥 Response Body: ${response.body}');
    }
  }

  static Future<http.Response> post(
    String url,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
  }) async {
    try {
      final fullUrl = _getFullUrl(url);
      final requestHeaders = {
        'accept': '*/*',
        'Content-Type': 'application/json',
        ...?headers,
      };
      
      _logRequest('POST', fullUrl, requestHeaders, body);

      final response = await http
          .post(
            Uri.parse(fullUrl),
            headers: requestHeaders,
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 10));
      
      _logResponse('POST', fullUrl, response);
      return response;
    } catch (e) {
      if (kDebugMode) debugPrint('‼️ [NETWORK ERROR] POST $url: $e');
      throw Exception('Failed to perform network request: $e');
    }
  }

  static Future<http.Response> get(
    String url, {
    Map<String, String>? headers,
  }) async {
    try {
      final fullUrl = _getFullUrl(url);
      final requestHeaders = {
        'accept': '*/*',
        'Content-Type': 'application/json',
        ...?headers,
      };

      _logRequest('GET', fullUrl, requestHeaders);

      final response = await http
          .get(
            Uri.parse(fullUrl),
            headers: requestHeaders,
          )
          .timeout(const Duration(seconds: 10));

      _logResponse('GET', fullUrl, response);
      return response;
    } catch (e) {
      if (kDebugMode) debugPrint('‼️ [NETWORK ERROR] GET $url: $e');
      throw Exception('Failed to perform network request: $e');
    }
  }

  static Future<http.Response> patch(
    String url,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
  }) async {
    try {
      final fullUrl = _getFullUrl(url);
      final requestHeaders = {
        'accept': '*/*',
        'Content-Type': 'application/json',
        ...?headers,
      };

      _logRequest('PATCH', fullUrl, requestHeaders, body);

      final response = await http
          .patch(
            Uri.parse(fullUrl),
            headers: requestHeaders,
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 10));

      _logResponse('PATCH', fullUrl, response);
      return response;
    } catch (e) {
      if (kDebugMode) debugPrint('‼️ [NETWORK ERROR] PATCH $url: $e');
      throw Exception('Failed to perform network request: $e');
    }
  }

  static Future<http.Response> delete(
    String url, {
    Map<String, String>? headers,
  }) async {
    try {
      final fullUrl = _getFullUrl(url);
      final requestHeaders = {
        'accept': '*/*',
        'Content-Type': 'application/json',
        ...?headers,
      };

      _logRequest('DELETE', fullUrl, requestHeaders);

      final response = await http
          .delete(
            Uri.parse(fullUrl),
            headers: requestHeaders,
          )
          .timeout(const Duration(seconds: 10));

      _logResponse('DELETE', fullUrl, response);
      return response;
    } catch (e) {
      if (kDebugMode) debugPrint('‼️ [NETWORK ERROR] DELETE $url: $e');
      throw Exception('Failed to perform network request: $e');
    }
  }
}
