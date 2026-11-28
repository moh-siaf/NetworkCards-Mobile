import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/reset_password_controller.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/auth_text_field.dart';

class ResetPasswordPage extends GetView<ResetPasswordController> {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthPageScaffold(
      title: 'تعيين كلمة مرور جديدة',
      formKey: controller.formKey,
      isLoading: controller.isLoading,
      errorMessage: controller.errorMessage,
      children: [
        AuthTextField(controller: controller.codeController, label: 'رمز التحقق', icon: Icons.verified_outlined, keyboardType: TextInputType.number, validator: AuthFieldValidators.verificationCode),
        AuthTextField(controller: controller.passwordController, label: 'كلمة المرور الجديدة', icon: Icons.lock_outline, obscureText: true, validator: AuthFieldValidators.password),
        AuthTextField(controller: controller.confirmPasswordController, label: 'تأكيد كلمة المرور', icon: Icons.lock_outline, obscureText: true, validator: AuthFieldValidators.password),
        AuthSubmitButton(label: 'تحديث كلمة المرور', isLoading: controller.isLoading, onPressed: controller.submit),
      ],
    );
  }
}
