import '../../domain/entities/package_entity.dart';

class PackageModel extends PackageEntity {
  const PackageModel({
    required super.id,
    required super.name,
    required super.price,
    required super.currency,
    required super.availableCardsCount,
    super.description,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) => PackageModel(
        id: (json['id'] as num).toInt(),
        name: json['name'] as String? ?? '',
        price: (json['price'] as num?)?.toInt() ?? 0,
        currency: json['currency'] as String? ?? 'YER',
        availableCardsCount:
            (json['available_cards_count'] as num?)?.toInt() ?? 0,
        description: json['description'] as String?,
      );
}
