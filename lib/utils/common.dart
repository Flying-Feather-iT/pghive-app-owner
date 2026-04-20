import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

Future<String?> getAccessToken() async {
  final prefs = await SharedPreferences.getInstance();
  final userDataString = prefs.getString('user_data');
  if (userDataString != null) {
    final Map<String, dynamic> userData = jsonDecode(userDataString);
    return userData['access_token'];
  }
  return null;
}
