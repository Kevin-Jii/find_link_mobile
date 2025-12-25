import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../constants/api_constants.dart';
import '../../../../networking/dio_client.dart';
import '../../domain/entities/user.dart';

part 'auth_remote_data_source.g.dart';

abstract class AuthRemoteDataSource {
  Future<User> signIn({required String mobile, required String password});
  Future<User> register(
      {required String mobile, required String password, String? displayName});
  Future<void> signOut();
  Future<User?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._dio);
  final Dio _dio;

  @override
  Future<User> signIn(
      {required String mobile, required String password}) async {
    final response = await _dio.post(ApiConstants.login,
        data: {'mobile': mobile, 'password': password});
    // 后端返回格式: {"code":200,"data":{"token":"xxx","user_id":3,"nickname":"xxx"}}
    return User.fromJson(response.data['data']);
  }

  @override
  Future<User> register(
      {required String mobile,
      required String password,
      String? displayName}) async {
    final response = await _dio.post(ApiConstants.register, data: {
      'mobile': mobile,
      'password': password,
      if (displayName != null) 'displayName': displayName,
    });
    return User.fromJson(response.data['data']);
  }

  @override
  Future<void> signOut() async {
    await _dio.post(ApiConstants.logout);
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final response = await _dio.get('${ApiConstants.auth}/me');
      return User.fromJson(response.data);
    } catch (_) {
      return null;
    }
  }
}

@riverpod
AuthRemoteDataSource authRemoteDataSource(AuthRemoteDataSourceRef ref) {
  return AuthRemoteDataSourceImpl(ref.watch(dioProvider));
}
