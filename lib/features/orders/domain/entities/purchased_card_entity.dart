class PurchasedCardEntity {
  const PurchasedCardEntity({required this.id, required this.code});
  final int id;
  final String code;
}

class OrderCardGroupEntity {
  const OrderCardGroupEntity({required this.networkName, required this.packageName, required this.cards});
  final String networkName;
  final String packageName;
  final List<PurchasedCardEntity> cards;
}
