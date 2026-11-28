import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/register.dart';
import 'auth_action_controller.dart';

class RegisterController extends AuthActionController {
  RegisterController(this.registerUseCase);
  final Register registerUseCase;
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    if (passwordController.text != confirmPasswordController.text) {
      errorMessage.value = 'كلمتا المرور غير متطابقتين.';
      return;
    }
    await runAction(() async {
      final email = emailController.text.trim();
      await registerUseCase(
        name: nameController.text.trim(),
        email: email,
        phone: phoneController.text.trim(),
        password: passwordController.text,
      );
      Get.toNamed('/auth/verify-email', arguments: email);
      Get.snackbar('تحقق من بريدك', 'أرسلنا رمز التحقق إلى بريدك الإلكتروني.');
    });
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
