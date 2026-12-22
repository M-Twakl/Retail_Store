import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  const AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required AuthLocalDataSource local,
  })  : _remote = remote,
        _local = local;

  @override
  Future<UserEntity> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    final localMatch = _local.findRegisteredUser(usernameOrEmail, password);
    if (localMatch != null) {
      await _local.saveSession(localMatch);
      return localMatch;
    }

    final user = await _remote.login(
      username: usernameOrEmail.trim(),
      password: password,
    );
    await _local.saveSession(user);
    return user;
  }

  @override
  Future<UserEntity> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    final user = await _remote.signUp(
      username: username.trim(),
      email: email.trim(),
      password: password,
    );
    await _local.saveRegisteredUser(user, password);
    await _local.saveSession(user);
    return user;
  }

  @override
  Future<UserEntity?> checkSession() async {
    return _local.getCachedUser();
  }

  @override
  Future<void> logout() async {
    await _local.clearSession();
  }
}
