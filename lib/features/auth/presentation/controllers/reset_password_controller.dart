import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/reset_password.dart';
import 'auth_action_controller.dart';

class ResetPasswordController extends AuthActionController {
  ResetPasswordController(this.resetPasswordUseCase);
  final ResetPassword resetPasswordUseCase;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final codeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    emailController.text = Get.arguments?.toString() ?? '';
  }

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    if (passwordController.text != confirmPasswordController.text) {
      errorMessage.value = 'كلمتا المرور غير متطابقتين.';
      return;
    }
    await runAction(() async {
      await resetPasswordUseCase(
        email: emailController.text.trim(),
        code: codeController.text.trim(),
        password: passwordController.text,
      );
      Get.offAllNamed('/login');
      Get.snackbar('تم التحديث', 'يمكنك الآن تسجيل الدخول بكلمة المرور الجديدة.');
    });
  }

  @override
  void onClose() {
    emailController.dispose();
    codeController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
