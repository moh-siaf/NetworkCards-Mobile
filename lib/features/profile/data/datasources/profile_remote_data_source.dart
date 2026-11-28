import 'package:dio/dio.dart';
import '../models/profile_model.dart';

class ProfileRemoteDataSource {
  ProfileRemoteDataSource(this.dio);
  final Dio dio;

  Future<ProfileModel> getProfile() async {
    final response = await dio.get('auth/me');
    final data = Map<String, dynamic>.from(response.data['data'] as Map);
    return ProfileModel.fromJson(Map<String, dynamic>.from(data['user'] as Map));
  }

  Future<ProfileModel> updateProfile({required String name, String? phone}) async {
    final response = await dio.patch('auth/profile', data: {'name': name, 'phone': phone});
    final data = Map<String, dynamic>.from(response.data['data'] as Map);
    return ProfileModel.fromJson(Map<String, dynamic>.from(data['user'] as Map));
  }

  Future<void> updatePassword({required String currentPassword, required String password, required String passwordConfirmation}) async {
    await dio.put('auth/password', data: {'current_password': currentPassword, 'password': password, 'password_confirmation': passwordConfirmation});
  }
}
