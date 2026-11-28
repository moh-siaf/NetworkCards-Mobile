import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/register_controller.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/auth_text_field.dart';

class RegisterPage extends GetView<RegisterController> {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthPageScaffold(
      title: 'إنشاء حساب',
      formKey: controller.formKey,
      isLoading: controller.isLoading,
      errorMessage: controller.errorMessage,
      children: [
        AuthTextField(controller: controller.nameController, label: 'الاسم', icon: Icons.person_outline),
        AuthTextField(controller: controller.emailController, label: 'البريد الإلكتروني', icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress, validator: AuthFieldValidators.email),
        AuthTextField(controller: controller.phoneController, label: 'رقم الهاتف', icon: Icons.phone_outlined, keyboardType: TextInputType.phone),
        AuthTextField(controller: controller.passwordController, label: 'كلمة المرور', icon: Icons.lock_outline, obscureText: true, validator: AuthFieldValidators.password),
        AuthTextField(controller: controller.confirmPasswordController, label: 'تأكيد كلمة المرور', icon: Icons.lock_outline, obscureText: true, validator: AuthFieldValidators.password),
        AuthSubmitButton(label: 'إنشاء الحساب', isLoading: controller.isLoading, onPressed: controller.submit),
        TextButton(onPressed: () => Get.offNamed('/login'), child: const Text('لديك حساب؟ تسجيل الدخول')),
      ],
    );
  }
}
