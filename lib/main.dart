import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/product_list_view.dart';
import 'routes/app_routes.dart';
import 'routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: AppRoutes.productList,
      getPages: AppPages.pages,
    );
  }
}
