import 'package:fpdart/fpdart.dart';

abstract class AuthRepository {
  Future<Either<String, String>> login(String email, String password);
  Future<Either<String, String>> signup(
    String name,
    String email,
    String password,
  );
  Future<void> logout();
  Future<bool> isAuthenticated();
}
