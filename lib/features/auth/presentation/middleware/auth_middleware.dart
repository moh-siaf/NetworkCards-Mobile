import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/session_service.dart';
import '../../../../app/routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final session = Get.find<SessionService>();
    if (session.isAuthenticated) return null;
    return RouteSettings(
      name: AppRoutes.login,
      arguments: {'next': route},
    );
  }
}
