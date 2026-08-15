import 'package:get/get.dart';
import 'package:library_application/api/models/category_book_model.dart';
import 'package:library_application/api/services/api_service.dart';

class CategoryController extends GetxController {
  static CategoryController get to => Get.find();

  final ApiService _apiService = Get.find<ApiService>();

  final RxList<Category> categories = <Category>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      final cats = await _apiService.getCategories();
      categories.assignAll(cats);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل جلب الفئات');
    } finally {
      isLoading.value = false;
    }
  }

  Future<String> getCategoryNameById(int categoryId) async {
    try {
      return await _apiService.getCategoryNameById(categoryId);
    } catch (e) {
      return 'غير معروف';
    }
  }

  Category? getCategoryById(int id) {
    try {
      return categories.firstWhere((cat) => cat.id == id);
    } catch (e) {
      return null;
    }
  }
}
