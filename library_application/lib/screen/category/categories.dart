import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/controllers/category_controller.dart';
import 'package:library_application/wedget/text.dart';

class Categorie extends StatelessWidget {
  const Categorie({super.key});

  static const screenRoute = AppRoutes.categories;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CategoryController>();

    return Obx(() {
      if (controller.isLoading.value && controller.categories.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.categories.isEmpty) {
        return const Center(
          child: TextCustme(
            text: 'لا توجد فئات حالياً',
            fontSize: 16,
            color: Colors.white,
          ),
        );
      }

      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: controller.categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final category = controller.categories[index];
            return GestureDetector(
              onTap: () {
                Get.toNamed(
                  AppRoutes.categoryDetail,
                  arguments: {
                    'category': category.name,
                    'categoryId': category.id.toString(),
                  },
                );
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue[800]!, Colors.blue[600]!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: TextCustme(
                    text: category.name,
                    fontSize: 14,
                    color: Colors.white,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
