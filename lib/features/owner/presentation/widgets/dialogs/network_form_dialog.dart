import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/owner_controller.dart';

void showNetworkFormDialog(
  BuildContext context,
  OwnerController controller, {
  Map<String, dynamic>? network,
}) {
  final name = TextEditingController(text: network?['name']?.toString() ?? '');
  final description = TextEditingController(text: network?['description']?.toString() ?? '');
  Get.dialog(AlertDialog(
    title: Text(network == null ? 'إضافة شبكة' : 'تعديل الشبكة'),
    content: Column(mainAxisSize: MainAxisSize.min, children: [
      TextField(controller: name, decoration: const InputDecoration(labelText: 'اسم الشبكة')),
      TextField(controller: description, decoration: const InputDecoration(labelText: 'الوصف'), maxLines: 3),
    ]),
    actions: [
      TextButton(onPressed: Get.back, child: const Text('إلغاء')),
      FilledButton(onPressed: () {
        if (name.text.trim().isEmpty) {
          Get.snackbar('بيانات ناقصة', 'أدخل اسم الشبكة.');
          return;
        }
        controller.saveNetwork(
          id: network == null ? null : (network['id'] as num).toInt(),
          name: name.text.trim(),
          description: description.text.trim(),
        );
      }, child: const Text('حفظ')),
    ],
  )).then((_) { name.dispose(); description.dispose(); });
}
