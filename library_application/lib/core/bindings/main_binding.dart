import 'package:get/get.dart';
import 'package:library_application/api/services/api_service.dart';
import 'package:library_application/api/services/user_session.dart';
import 'package:library_application/controllers/book_controller.dart';
import 'package:library_application/controllers/category_controller.dart';
import 'package:library_application/controllers/user_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<ApiService>(() => ApiService(), fenix: true);
    Get.lazyPut<UserSession>(() => UserSession(), fenix: true);

    // Controllers
    Get.lazyPut<BookController>(() => BookController(), fenix: true);
    Get.lazyPut<CategoryController>(() => CategoryController(), fenix: true);
    Get.lazyPut<UserController>(() => UserController(), fenix: true);
  }
}
