class NetworkEntity {
  const NetworkEntity({
    required this.id,
    required this.name,
    this.description,
    this.logoUrl,
  });

  final int id;
  final String name;
  final String? description;
  final String? logoUrl;
}
