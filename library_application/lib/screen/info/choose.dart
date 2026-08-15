import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/core/routes/app_routes.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  static const screenRoute = AppRoutes.adminDashboard;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('لوحة التحكم')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.book),
              label: const Text('إدارة الكتب'),
              onPressed: () => Get.toNamed(AppRoutes.adminAddBook),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.category),
              label: const Text('إدارة الفئات'),
              onPressed: () => Get.toNamed(AppRoutes.adminAddCategory),
            ),
          ],
        ),
      ),
    );
  }
}