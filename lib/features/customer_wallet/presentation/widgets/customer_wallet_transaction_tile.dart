import 'package:flutter/material.dart';

class CustomerWalletTransactionTile extends StatelessWidget {
  const CustomerWalletTransactionTile({super.key, required this.transaction, required this.currency});
  final Map<String, dynamic> transaction;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final debit = transaction['direction'] == 'debit';
    final amount = (transaction['amount'] as num?)?.toInt() ?? 0;
    final title = transaction['description']?.toString().trim();
    return ListTile(
      leading: CircleAvatar(child: Icon(debit ? Icons.arrow_upward : Icons.arrow_downward)),
      title: Text(title == null || title.isEmpty ? _label(transaction['type']) : title),
      subtitle: Text(_date(transaction['created_at'])),
      trailing: Text('${debit ? '-' : '+'}$amount $currency', style: TextStyle(fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface)),
    );
  }

  String _label(dynamic type) => switch (type?.toString()) {
        'purchase' => 'شراء',
        'refund' => 'استرداد',
        'top_up' => 'شحن المحفظة',
        _ => 'عملية مالية',
      };

  String _date(dynamic value) {
    if (value == null) return '';
    final parsed = DateTime.tryParse(value.toString());
    if (parsed == null) return value.toString();
    final date = parsed.toLocal();
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}  ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
