import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/datasources/owner_remote_data_source.dart';

class OwnerController extends GetxController {
  OwnerController(this._source);
  final OwnerRemoteDataSource _source;
  final networks = <Map<String, dynamic>>[].obs;
  final packages = <Map<String, dynamic>>[].obs;
  final selectedNetwork = Rxn<Map<String, dynamic>>();
  final loading = false.obs;
  final message = RxnString();

  @override
  void onInit() { super.onInit(); loadNetworks(); }

  Future<void> loadNetworks() async {
    loading.value = true; message.value = null;
    try { networks.assignAll(await _source.networks()); }
    catch (e) { message.value = _error(e); }
    finally { loading.value = false; }
  }

  Future<void> selectNetwork(Map<String, dynamic> network) async {
    selectedNetwork.value = network; packages.clear(); loading.value = true; message.value = null;
    try { packages.assignAll(await _source.packages((network['id'] as num).toInt())); }
    catch (e) { message.value = _error(e); }
    finally { loading.value = false; }
  }

  Future<void> saveNetwork({int? id, required String name, required String description}) async {
    try {
      if (id == null) { await _source.createNetwork(name, description); }
      else { await _source.updateNetwork(id, name, description); }
      await loadNetworks(); Get.back(); Get.snackbar('تم', 'تم حفظ الشبكة');
    } catch (e) { Get.snackbar('تعذر الحفظ', _error(e)); }
  }

  Future<void> savePackage({int? id, required String name, required int price, required String description, bool active = true}) async {
    final network = selectedNetwork.value; if (network == null) return;
    final networkId = (network['id'] as num).toInt();
    try {
      if (id == null) { await _source.createPackage(networkId, name, price, description, active); }
      else { await _source.updatePackage(networkId, id, name, price, description, active); }
      await selectNetwork(network); Get.back(); Get.snackbar('تم', 'تم حفظ الباقة');
    } catch (e) { Get.snackbar('تعذر الحفظ', _error(e)); }
  }

  Future<void> deleteNetwork(int id) async {
    try {
      await _source.deleteNetwork(id);
      if (selectedNetwork.value?['id'] == id) {
        selectedNetwork.value = null;
        packages.clear();
      }
      await loadNetworks();
      Get.snackbar('تم الحذف', 'تم حذف الشبكة.');
    } catch (e) {
      Get.snackbar('تعذر الحذف', _error(e));
    }
  }

  Future<void> deletePackage(int id) async {
    final network = selectedNetwork.value;
    if (network == null) return;
    try {
      await _source.deletePackage((network['id'] as num).toInt(), id);
      await selectNetwork(network);
      Get.snackbar('تم الحذف', 'تم حذف الباقة.');
    } catch (e) {
      Get.snackbar('تعذر الحذف', _error(e));
    }
  }

  final isImporting = false.obs;

  Future<void> importCards(int packageId, String csvText) async {
    final content = csvText.trim();
    if (content.isEmpty) {
      Get.snackbar('ملف فارغ', 'ألصق محتوى CSV أولاً.');
      return;
    }
    if (utf8.encode(content).length > 10 * 1024 * 1024) {
      Get.snackbar('حجم كبير', 'الحد الأقصى لحجم الاستيراد 10 ميجابايت.');
      return;
    }
    final header = content.split(RegExp(r'\r?\n')).first.replaceFirst('\uFEFF', '').toLowerCase();
    if (header.split(',').map((value) => value.trim()).where((value) => value == 'code').length != 1) {
      Get.snackbar('تنسيق غير صحيح', 'يجب أن يحتوي السطر الأول على عمود code واحد فقط.');
      return;
    }
    isImporting.value = true;
    try {
      final data = await _source.importCards(packageId, content);
      Get.back();
      Get.snackbar('اكتمل الاستيراد', 'تم استيراد ${data['imported_rows']} كرت، وتجاوز ${data['skipped_rows']} صف.');
      if (selectedNetwork.value != null) await selectNetwork(selectedNetwork.value!);
    } catch (e) {
      Get.snackbar('فشل الاستيراد', _error(e));
    } finally {
      isImporting.value = false;
    }
  }

  String _error(Object error) {
    if (error is DioException && error.response?.statusCode == 401) return 'يلزم تسجيل الدخول بحساب صاحب الشبكة.';
    if (error is DioException && error.response?.statusCode == 403) return 'ليس لديك صلاحية إدارة هذه البيانات.';
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map && data['errors'] is Map) {
        final errors = (data['errors'] as Map).values
            .whereType<List>()
            .expand((messages) => messages)
            .map((message) => message.toString())
            .toList();
        if (errors.isNotEmpty) return errors.join('\n');
      }
      if (data is Map && data['message'] != null) return data['message'].toString();
      return 'تعذر الاتصال بالخادم.';
    }
    return 'حدث خطأ غير متوقع.';
  }
}
