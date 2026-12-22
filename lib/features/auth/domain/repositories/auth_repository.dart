import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login({
    required String usernameOrEmail,
    required String password,
  });

  Future<UserEntity> signUp({
    required String username,
    required String email,
    required String password,
  });

  Future<UserEntity?> checkSession();

  Future<void> logout();
}
