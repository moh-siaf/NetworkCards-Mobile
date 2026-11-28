import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/owner_controller.dart';

void showImportCardsDialog(BuildContext context, OwnerController controller, int packageId) {
  final csv = TextEditingController(text: 'code,serial\n');
  Get.dialog(AlertDialog(
    title: const Text('استيراد كروت CSV'),
    content: SizedBox(width: 520, child: SingleChildScrollView(child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('ألصق محتوى CSV. العمود code إجباري وserial اختياري. تُتجاوز الأكواد المكررة تلقائياً.'),
        const SizedBox(height: 10),
        const SelectableText('code,serial\nCARD-001,001\nCARD-002,002'),
        const SizedBox(height: 12),
        TextField(
          controller: csv, minLines: 7, maxLines: 12,
          keyboardType: TextInputType.multiline,
          decoration: const InputDecoration(
            labelText: 'محتوى CSV', alignLabelWithHint: true,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        Text('الحد الأقصى 10 ميجابايت.', style: Theme.of(context).textTheme.bodySmall),
      ],
    ))),
    actions: [
      TextButton(onPressed: Get.back, child: const Text('إلغاء')),
      Obx(() => FilledButton.icon(
        onPressed: controller.isImporting.value ? null : () => controller.importCards(packageId, csv.text),
        icon: controller.isImporting.value
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : const Icon(Icons.upload_file),
        label: const Text('استيراد'),
      )),
    ],
  ), barrierDismissible: false).then((_) => csv.dispose());
}
