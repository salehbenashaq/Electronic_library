import 'package:get/get.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/core/bindings/home_binding.dart';
import 'package:library_application/core/bindings/auth_binding.dart';
import 'package:library_application/api/models/category_book_model.dart';
import 'package:library_application/screen/Auth/splash.dart';
import 'package:library_application/screen/Auth/welcome.dart';
import 'package:library_application/screen/Auth/login.dart';
import 'package:library_application/screen/Auth/signup.dart';
import 'package:library_application/screen/admin_add_book.dart';
import 'package:library_application/screen/admin_add_category.dart';
import 'package:library_application/screen/book/bookHome.dart';
import 'package:library_application/screen/book/book_detail.dart';
import 'package:library_application/screen/book/homepage.dart';
import 'package:library_application/screen/book/libraryMe.dart';
import 'package:library_application/screen/category/categories.dart';
import 'package:library_application/screen/category/category_detail.dart';
import 'package:library_application/screen/info/PolicyPage.dart';
import 'package:library_application/screen/info/about.dart';
import 'package:library_application/screen/info/choose.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.welcome,
      page: () => const Welcome(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const SignupPage(),
      transition: Transition.rightToLeftWithFade,
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const LoginPage(),
      transition: Transition.rightToLeftWithFade,
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const Homepage(),
      transition: Transition.cupertino,
      participatesInRootNavigator: true,
      binding: HomeBinding(),
      children: [
        GetPage(
          name: AppRoutes.books,
          page: () => const Bookhome(),
          transition: Transition.fadeIn,
        ),
        GetPage(
          name: AppRoutes.categories,
          page: () => const Categorie(),
          transition: Transition.fadeIn,
        ),
      ],
    ),
    GetPage(
      name: AppRoutes.library,
      page: () => const LibraryMe(),
      transition: Transition.rightToLeftWithFade,
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.categoryDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;
        final category = args?['category'] ?? '';
        final categoryId = args?['categoryId'] ?? '';
        return CategoryDetail(category: category, categoryId: categoryId);
      },
      transition: Transition.zoom,
    ),
    GetPage(
      name: AppRoutes.bookDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;
        final book = args?['book'] as Book? ?? Book.empty();
        final cameFromLibrary = args?['cameFromLibrary'] == true;
        return BookDetail(book: book, cameFromLibrary: cameFromLibrary);
      },
      transition: Transition.size,
    ),
    GetPage(
      name: AppRoutes.about,
      page: () => const About(),
    ),
    GetPage(
      name: AppRoutes.privacy,
      page: () => const PrivacyPolicyPage(),
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminDashboard(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.adminAddBook,
      page: () => const AdminAddBookPage(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.adminAddCategory,
      page: () => const AdminAddCategoryPage(),
      transition: Transition.rightToLeftWithFade,
    ),
  ];
}
