import 'package:flutter/material.dart';

class OwnerNetworkCard extends StatelessWidget {
  const OwnerNetworkCard({
    super.key,
    required this.network,
    required this.isSelected,
    required this.isLoading,
    required this.packages,
    required this.onExpand,
    required this.onEdit,
    required this.onDelete,
    required this.onDeletePackage,
    required this.onAddPackage,
    required this.onEditPackage,
    required this.onImportCards,
  });

  final Map<String, dynamic> network;
  final bool isSelected;
  final bool isLoading;
  final List<Map<String, dynamic>> packages;
  final VoidCallback onExpand;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<int> onDeletePackage;
  final VoidCallback onAddPackage;
  final ValueChanged<Map<String, dynamic>> onEditPackage;
  final ValueChanged<int> onImportCards;

  @override
  Widget build(BuildContext context) => Card(
        child: ExpansionTile(
          leading: const CircleAvatar(child: Icon(Icons.wifi)),
          title: Text(network['name']?.toString() ?? ''),
          subtitle: Text(
            'الحالة: ${network['status'] ?? 'قيد المراجعة'}  •  الباقات: ${network['packages_count'] ?? 0}',
          ),
          onExpansionChanged: (open) {
            if (open) onExpand();
          },
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(children: [
                TextButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('تعديل الشبكة'),
                ),
                IconButton(
                  tooltip: 'حذف الشبكة',
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: onAddPackage,
                  icon: const Icon(Icons.add),
                  label: const Text('إضافة باقة'),
                ),
              ]),
            ),
            if (isSelected && isLoading)
              const Padding(
                padding: EdgeInsets.all(18),
                child: CircularProgressIndicator(),
              )
            else if (isSelected && packages.isEmpty)
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text('لا توجد باقات لهذه الشبكة.'),
              )
            else if (isSelected)
              ...packages.map((package) => _OwnerPackageTile(
                    package: package,
                    onEdit: () => onEditPackage(package),
                    onImport: () => onImportCards((package['id'] as num).toInt()),
                    onDelete: () => _confirmDeletePackage(context, package, () => onDeletePackage((package['id'] as num).toInt())),
                  )),
          ],
        ),
      );
}

class _OwnerPackageTile extends StatelessWidget {
  const _OwnerPackageTile({
    required this.package,
    required this.onEdit,
    required this.onImport,
    required this.onDelete,
  });

  final Map<String, dynamic> package;
  final VoidCallback onEdit;
  final VoidCallback onImport;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => ListTile(
        title: Text(package['name']?.toString() ?? ''),
        subtitle: Text(
          '${package['price'] ?? 0} ${package['currency'] ?? 'YER'}  •  المتاح: ${package['available_cards_count'] ?? 0}  •  ${package['is_active'] == true ? 'مفعّلة' : 'مخفية'}',
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') onEdit();
            if (value == 'import') onImport();
            if (value == 'delete') onDelete();
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'edit', child: Text('تعديل الباقة')),
            PopupMenuItem(value: 'import', child: Text('استيراد كروت CSV')),
            PopupMenuItem(value: 'delete', child: Text('حذف الباقة')), 
          ],
        ),
      );
}


void _confirmDeletePackage(BuildContext context, Map<String, dynamic> package, VoidCallback onDelete) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('حذف الباقة'),
      content: Text('هل تريد حذف باقة «${package['name'] ?? ''}»؟'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
        FilledButton(
          onPressed: () { Navigator.pop(dialogContext); onDelete(); },
          child: const Text('حذف'),
        ),
      ],
    ),
  );
}
