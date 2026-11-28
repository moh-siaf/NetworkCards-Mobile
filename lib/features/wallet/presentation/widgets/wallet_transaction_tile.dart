import 'package:flutter/material.dart';

class WalletTransactionTile extends StatelessWidget {
  const WalletTransactionTile({super.key, required this.transaction, required this.currency});
  final Map<String, dynamic> transaction;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final debit = transaction['direction'] == 'debit';
    final amount = transaction['amount'] ?? 0;
    return ListTile(
      leading: Icon(debit ? Icons.arrow_upward : Icons.arrow_downward),
      title: Text(transaction['description']?.toString() ?? _type(transaction['type'])),
      subtitle: Text(transaction['created_at']?.toString() ?? ''),
      trailing: Text('${debit ? '-' : '+'}$amount $currency'),
    );
  }

  String _type(dynamic value) => switch (value?.toString()) {
        'sale' => 'عملية بيع',
        'withdrawal' => 'سحب',
        'refund' => 'استرداد',
        _ => 'عملية مالية',
      };
}
