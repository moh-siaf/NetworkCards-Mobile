import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('حسابي')),
    body: Obx(() {
      if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
      if (controller.profile.value == null && controller.error.value != null) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [Text(controller.error.value!), const SizedBox(height: 12), OutlinedButton(onPressed: controller.load, child: const Text('إعادة المحاولة'))])));
      final profile = controller.profile.value;
      final name = profile?.name.trim() ?? '';
      return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 30), children: [
        Card(child: Padding(padding: const EdgeInsets.all(20), child: Row(children: [
          CircleAvatar(radius: 28, backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest, foregroundColor: Theme.of(context).colorScheme.onSurface, child: Text(name.isNotEmpty ? name.substring(0, 1) : '?', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold))),
          const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name.isNotEmpty ? name : 'حساب العميل', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: 5), Text(profile?.email ?? '', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant))])),
        ]))),
        const SizedBox(height: 22),
        Text('البيانات الشخصية', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
          TextField(controller: controller.nameController, textInputAction: TextInputAction.next, decoration: const InputDecoration(labelText: 'الاسم', prefixIcon: Icon(Icons.person_outline_rounded))),
          const SizedBox(height: 14),
          TextField(controller: controller.phoneController, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'رقم الهاتف', prefixIcon: Icon(Icons.phone_outlined))),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: Obx(() => FilledButton.icon(onPressed: controller.isSaving.value ? null : controller.saveProfile, icon: controller.isSaving.value ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save_outlined), label: const Text('حفظ التغييرات')))),
        ]))),
        const SizedBox(height: 12),
        Card(child: Theme(data: Theme.of(context).copyWith(dividerColor: Colors.transparent), child: ExpansionTile(
          leading: Icon(Icons.lock_outline_rounded, color: Theme.of(context).colorScheme.primary),
          title: const Text('تغيير كلمة المرور', style: TextStyle(fontWeight: FontWeight.w700)),
          subtitle: const Text('افتح هذا القسم عند رغبتك بتحديث كلمة المرور'),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            TextField(controller: controller.currentPasswordController, obscureText: true, decoration: const InputDecoration(labelText: 'كلمة المرور الحالية', prefixIcon: Icon(Icons.lock_outline))),
            const SizedBox(height: 12),
            TextField(controller: controller.passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'كلمة المرور الجديدة', prefixIcon: Icon(Icons.password_rounded))),
            const SizedBox(height: 12),
            TextField(controller: controller.confirmationController, obscureText: true, decoration: const InputDecoration(labelText: 'تأكيد كلمة المرور الجديدة', prefixIcon: Icon(Icons.check_circle_outline))),
            const SizedBox(height: 14),
            SizedBox(width: double.infinity, child: Obx(() => OutlinedButton.icon(onPressed: controller.isChangingPassword.value ? null : controller.changePassword, icon: controller.isChangingPassword.value ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.key_rounded), label: const Text('تحديث كلمة المرور')))),
          ],
        ))),
        if (controller.error.value != null) Padding(padding: const EdgeInsets.only(top: 14), child: Text(controller.error.value!, style: TextStyle(color: Theme.of(context).colorScheme.error))),
      ]);
    }),
  );
}
