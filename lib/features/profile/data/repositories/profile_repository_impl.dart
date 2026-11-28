import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this.remote);
  final ProfileRemoteDataSource remote;
  @override Future<ProfileEntity> getProfile() => remote.getProfile();
  @override Future<ProfileEntity> updateProfile({required String name, String? phone}) => remote.updateProfile(name: name, phone: phone);
  @override Future<void> updatePassword({required String currentPassword, required String password, required String passwordConfirmation}) => remote.updatePassword(currentPassword: currentPassword, password: password, passwordConfirmation: passwordConfirmation);
}
