import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/request_password_reset.dart';
import 'auth_action_controller.dart';

class ForgotPasswordController extends AuthActionController {
  ForgotPasswordController(this.requestResetUseCase);
  final RequestPasswordReset requestResetUseCase;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    await runAction(() async {
      final email = emailController.text.trim();
      await requestResetUseCase(email: email);
      Get.toNamed('/auth/reset-password', arguments: email);
      Get.snackbar('تم الإرسال', 'إذا كان البريد مسجلاً فسيصلك رمز إعادة التعيين.');
    });
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
