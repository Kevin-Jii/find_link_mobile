import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/user.dart';
import '../data_sources/auth_remote_data_source.dart';

part 'auth_repository.g.dart';

abstract class AuthRepository {
  Future<User> signIn({required String mobile, required String password});
  Future<User> register(
      {required String mobile, required String password, String? displayName});
  Future<void> signOut();
  Future<User?> getCurrentUser();
}

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource);
  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<User> signIn({required String mobile, required String password}) {
    return _remoteDataSource.signIn(mobile: mobile, password: password);
  }

  @override
  Future<User> register(
      {required String mobile, required String password, String? displayName}) {
    return _remoteDataSource.register(
        mobile: mobile, password: password, displayName: displayName);
  }

  @override
  Future<void> signOut() => _remoteDataSource.signOut();

  @override
  Future<User?> getCurrentUser() => _remoteDataSource.getCurrentUser();
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepositoryImpl(ref.watch(authRemoteDataSourceProvider));
}
