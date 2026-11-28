import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../../../../app/routes/app_routes.dart';

class PurchaseController extends GetxController {
  PurchaseController(this._repository);
  final OrderRepository _repository;
  final quantity = 1.obs;
  final isSubmitting = false.obs;
  final errorMessage = RxnString();
  final createdOrder = Rxn<OrderEntity>();

  void increase(int maximum) { if (quantity.value < maximum) quantity.value++; }
  void decrease() { if (quantity.value > 1) quantity.value--; }

  Future<void> submit({required int packageId, required int maximum, required String networkName}) async {
    if (isSubmitting.value || maximum < 1) return;
    isSubmitting.value = true;
    errorMessage.value = null;
    try {
      createdOrder.value = await _repository.create(packageId: packageId, quantity: quantity.value);
      Get.toNamed(AppRoutes.checkout, arguments: {'orderId': createdOrder.value!.id, 'networkName': networkName});
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      if (status == 401) {
        errorMessage.value = 'يلزم تسجيل الدخول لإتمام الطلب.';
      } else if (status == 422) {
        errorMessage.value = _validationMessage(error.response?.data);
      } else {
        errorMessage.value = 'تعذر إنشاء الطلب. تحقق من الاتصال وحاول مجدداً.';
      }
    } catch (_) {
      errorMessage.value = 'حدث خطأ غير متوقع أثناء إنشاء الطلب.';
    } finally {
      isSubmitting.value = false;
    }
  }

  String _validationMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final errors = data['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final first = errors.values.first;
        if (first is List && first.isNotEmpty) return first.first.toString();
      }
      if (data['message'] is String) return data['message'] as String;
    }
    return 'الكمية المطلوبة غير متاحة حالياً.';
  }
}
