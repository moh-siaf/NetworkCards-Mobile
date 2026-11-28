class PackageEntity {
  const PackageEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.availableCardsCount,
    this.description,
  });

  final int id;
  final String name;
  final int price;
  final String currency;
  final int availableCardsCount;
  final String? description;
}
