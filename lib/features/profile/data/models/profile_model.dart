import '../../domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({required super.id, required super.name, required super.email, super.phone, required super.accountType});
  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    id: json['id'].toString(), name: json['name']?.toString() ?? '',
    email: json['email']?.toString() ?? '', phone: json['phone']?.toString(),
    accountType: json['account_type']?.toString() ?? 'customer',
  );
}
