import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiErrorHandler {
  ApiErrorHandler._();

  /// Parses the response body to extract error messages.
  /// Handles both single string messages and lists of messages (e.g. from NestJS).
  static String parseError(http.Response response) {
    try {
      final data = jsonDecode(response.body);
      if (data is Map && data.containsKey('message')) {
        final message = data['message'];
        if (message is List) {
          return message.join(', ');
        }
        return message.toString();
      }
    } catch (_) {}
    return 'Request failed with status: ${response.statusCode}';
  }

  /// Checks if the response body contains a logical failure (e.g., status: false).
  /// Returns the error message if a failure is found, otherwise returns null.
  static String? checkLogicalError(http.Response response) {
    try {
      final data = jsonDecode(response.body);
      if (data is Map && data['status'] == false) {
        return data['message']?.toString() ?? 'Operation failed';
      }
    } catch (_) {}
    return null;
  }
}
