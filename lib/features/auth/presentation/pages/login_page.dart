import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.wifi_rounded, size: 64),
                  const SizedBox(height: 16),
                  Text('مرحباً بعودتك', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 28),
                  TextFormField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'البريد الإلكتروني', prefixIcon: Icon(Icons.email_outlined)),
                    validator: (value) => value == null || !GetUtils.isEmail(value.trim()) ? 'أدخل بريداً إلكترونياً صحيحاً' : null,
                  ),
                  const SizedBox(height: 16),
                  Obx(() => TextFormField(
                    controller: controller.passwordController,
                    obscureText: controller.obscurePassword.value,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => controller.obscurePassword.toggle(),
                        icon: Icon(controller.obscurePassword.value ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty ? 'أدخل كلمة المرور' : null,
                  )),
                  Obx(() {
                    final message = controller.errorMessage.value;
                    if (message == null) return const SizedBox.shrink();
                    return Padding(padding: const EdgeInsets.only(top: 12), child: Text(message, style: TextStyle(color: Theme.of(context).colorScheme.error)));
                  }),
                  const SizedBox(height: 24),
                  Obx(() => FilledButton(
                    onPressed: controller.isLoading.value ? null : controller.submit,
                    child: controller.isLoading.value
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('دخول'),
                  )),
                  const SizedBox(height: 8),
                  TextButton(onPressed: () => Get.toNamed('/auth/forgot-password'), child: const Text('نسيت كلمة المرور؟')),
                  TextButton(onPressed: () => Get.toNamed('/auth/register'), child: const Text('إنشاء حساب جديد')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
