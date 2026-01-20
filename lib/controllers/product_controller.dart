import 'package:get/get.dart';
import '../services/product_service.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var isLoading = true.obs;
  var products = <Product>[].obs;

  final ProductService _service = ProductService();

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() async {
    try {
      isLoading.value = true;

      final result = await _service.fetchProducts();
      products.value = result;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load products');
    } finally {
      isLoading.value = false;
    }
  }
}
