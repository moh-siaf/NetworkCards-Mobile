import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/owner_controller.dart';

void showPackageFormDialog(
  BuildContext context,
  OwnerController controller, {
  Map<String, dynamic>? package,
}) {
  final name = TextEditingController(text: package?['name']?.toString() ?? '');
  final price = TextEditingController(text: package?['price']?.toString() ?? '');
  final description = TextEditingController(text: package?['description']?.toString() ?? '');
  var isActive = package?['is_active'] != false;
  Get.dialog(StatefulBuilder(builder: (context, setState) => AlertDialog(
    title: Text(package == null ? 'إضافة باقة' : 'تعديل الباقة'),
    content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
      TextField(controller: name, decoration: const InputDecoration(labelText: 'اسم الباقة')),
      TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'السعر بالريال اليمني')),
      TextField(controller: description, decoration: const InputDecoration(labelText: 'الوصف'), maxLines: 2),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('الباقة مفعّلة ومتاحة في المتجر'),
        value: isActive,
        onChanged: (value) => setState(() => isActive = value),
      ),
    ])),
    actions: [
      TextButton(onPressed: Get.back, child: const Text('إلغاء')),
      FilledButton(onPressed: () {
        final amount = int.tryParse(price.text.trim());
        if (name.text.trim().isEmpty || amount == null || amount < 1) {
          Get.snackbar('بيانات غير صحيحة', 'أدخل اسم الباقة وسعراً صحيحاً أكبر من صفر.');
          return;
        }
        controller.savePackage(
          id: package == null ? null : (package['id'] as num).toInt(),
          name: name.text.trim(), price: amount,
          description: description.text.trim(),
          active: isActive,
        );
      }, child: const Text('حفظ')),
    ],
  ))).then((_) { name.dispose(); price.dispose(); description.dispose(); });
}
