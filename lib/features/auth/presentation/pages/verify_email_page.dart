import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/verify_email_controller.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/auth_text_field.dart';

class VerifyEmailPage extends GetView<VerifyEmailController> {
  const VerifyEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthPageScaffold(
      title: 'تأكيد البريد الإلكتروني',
      formKey: controller.formKey,
      isLoading: controller.isLoading,
      errorMessage: controller.errorMessage,
      children: [
        Text(
          'أدخل الرمز المكوّن من 6 أرقام المرسل إلى ${controller.emailController.text}',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 18),
        AuthTextField(controller: controller.codeController, label: 'رمز التحقق', icon: Icons.verified_outlined, keyboardType: TextInputType.number, validator: AuthFieldValidators.verificationCode),
        AuthSubmitButton(label: 'تأكيد الحساب', isLoading: controller.isLoading, onPressed: controller.submit),
      ],
    );
  }
}
