import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../catalog/presentation/pages/catalog_page.dart';
import '../controllers/home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => const CatalogPage();
}
