import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/order_repository.dart';

class OrdersController extends GetxController {
  OrdersController(this._repository);
  final OrderRepository _repository;
  final orders = <OrderEntity>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();

  @override
  void onInit() { super.onInit(); load(); }

  Future<void> load() async {
    isLoading.value = true;
    errorMessage.value = null;
    try { orders.assignAll(await _repository.getOrders()); }
    on DioException catch (e) {
      errorMessage.value = e.response?.statusCode == 401 ? 'سجل الدخول لعرض طلباتك.' : 'تعذر تحميل الطلبات.';
    } catch (_) { errorMessage.value = 'تعذر قراءة بيانات الطلبات.'; }
    finally { isLoading.value = false; }
  }
}
