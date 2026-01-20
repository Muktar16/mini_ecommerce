import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../screens/product_details_view.dart';
import '../routes/app_routes.dart';

class ProductListView extends StatelessWidget {
  ProductListView({super.key});

  // It is usually better to find the controller if it's already initialized,
  // but Get.put is fine for the main view.
  final ProductController controller = Get.find<ProductController>();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      // Corrected the Obx closing syntax here
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return const Center(child: Text("No products found"));
        }

        return ListView.builder(
          itemCount: controller.products.length,
          itemBuilder: (context, index) { // Changed _ to context for clarity
            return ListTile(
              title: Text(controller.products[index].title),
              subtitle: Text('\$${controller.products[index].price}'),
              leading: const Icon(Icons.shopping_bag),
              onTap: () {
                 Get.to(
                  () => ProductDetailsView(product: product),
                );
              },
            );
          },
        );
      }), // Added the missing closing parenthesis for Obx
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     controller.updateProductList();
      //   },
      //   child: const Icon(Icons.refresh),
      //   backgroundColor: Colors.blue,
      // ),
    );
  }
}