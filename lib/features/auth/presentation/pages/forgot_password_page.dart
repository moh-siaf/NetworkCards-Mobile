import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/forgot_password_controller.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/auth_text_field.dart';

class ForgotPasswordPage extends GetView<ForgotPasswordController> {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthPageScaffold(
      title: 'استعادة كلمة المرور',
      formKey: controller.formKey,
      isLoading: controller.isLoading,
      errorMessage: controller.errorMessage,
      children: [
        const Text('أدخل بريدك الإلكتروني لإرسال رمز إعادة التعيين.'),
        const SizedBox(height: 18),
        AuthTextField(controller: controller.emailController, label: 'البريد الإلكتروني', icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress, validator: AuthFieldValidators.email),
        AuthSubmitButton(label: 'إرسال الرمز', isLoading: controller.isLoading, onPressed: controller.submit),
      ],
    );
  }
}
