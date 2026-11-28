import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
  Future<ProfileEntity> updateProfile({required String name, String? phone});
  Future<void> updatePassword({required String currentPassword, required String password, required String passwordConfirmation});
}
