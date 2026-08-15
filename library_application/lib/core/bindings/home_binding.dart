import 'package:get/get.dart';
import 'package:library_application/controllers/book_controller.dart';
import 'package:library_application/controllers/category_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookController>(() => BookController());
    Get.lazyPut<CategoryController>(() => CategoryController());
  }
}
