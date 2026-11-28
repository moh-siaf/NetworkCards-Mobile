import '../../domain/entities/network_entity.dart';

class NetworkModel extends NetworkEntity {
  const NetworkModel({
    required super.id,
    required super.name,
    super.description,
    super.logoUrl,
  });

  factory NetworkModel.fromJson(Map<String, dynamic> json) => NetworkModel(
        id: (json['id'] as num).toInt(),
        name: json['name'] as String? ?? '',
        description: json['description'] as String?,
        logoUrl: json['logo_url'] as String?,
      );
}
