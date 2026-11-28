import '../../domain/entities/wallet_entity.dart';

class WalletModel extends WalletEntity {
  const WalletModel({required super.balance, required super.currency});
  factory WalletModel.fromJson(Map<String, dynamic> json) => WalletModel(
    balance: (json['balance'] as num?)?.toInt() ?? 0,
    currency: json['currency']?.toString() ?? 'YER',
  );
}
