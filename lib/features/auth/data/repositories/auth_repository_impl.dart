import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../services/api_url_file.dart';
import '../../../../services/api_error_handler.dart';
import '../../../../services/network_request.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<Either<String, String>> login(String email, String password) async {
    try {
      final body = {'email': email, 'password': password};
      final response = await NetworkRequest.post(ApiUrlFile.login, body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Check for logical failure status in the body
        final logicalError = ApiErrorHandler.checkLogicalError(response);
        if (logicalError != null) {
          return Left(logicalError);
        }

        final data = jsonDecode(response.body);
        final token = data['accessToken'];
        if (token != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('accessToken', token);
          return Right(token);
        } else {
          return const Left('Access token not found in response');
        }
      } else {
        return Left(ApiErrorHandler.parseError(response));
      }
    } catch (e) {
      return Left('Login error: $e');
    }
  }

  @override
  Future<Either<String, String>> signup({
    required String email,
    required String password,
    required String contact,
  }) async {
    try {
      final body = {'email': email, 'password': password, 'contact': contact};
      final response = await NetworkRequest.post(ApiUrlFile.register, body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Check for logical failure status in the body
        final logicalError = ApiErrorHandler.checkLogicalError(response);
        if (logicalError != null) {
          return Left(logicalError);
        }

        final data = jsonDecode(response.body);
        final token = data['accessToken'];
        if (token != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('accessToken', token);
          return Right(token);
        } else {
          return const Left('Access token not found in response');
        }
      } else {
        return Left(ApiErrorHandler.parseError(response));
      }
    } catch (e) {
      return Left('Signup error: $e');
    }
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
  }

  @override
  Future<bool> isAuthenticated() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey('accessToken');
  }

  @override
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
  }
}
