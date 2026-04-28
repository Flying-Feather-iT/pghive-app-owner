import 'package:fpdart/fpdart.dart';

abstract class AuthRepository {
  Future<Either<String, String>> login(String email, String password);
  Future<Either<String, String>> signup({
    required String email,
    required String password,
    required String contact,
  });
  Future<void> logout();
  Future<bool> isAuthenticated();
  Future<String?> getToken();
}
