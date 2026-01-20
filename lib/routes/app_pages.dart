import 'package:get/get.dart';
import '../screens/product_list_view.dart';
import '../screens/product_details_view.dart';
import 'app_routes.dart';
import '../bindings/product_binding.dart';

class AppPages {
    static final pages = [
        GetPage(
            name: AppRoutes.productList,
            page: () => ProductListView(),
            binding: ProductBinding(),
        ),
        GetPage(
            name: AppRoutes.productDetails,
            page: () => ProductDetailsView(
                product: Get.arguments,
            ),
        ),
    ];
}