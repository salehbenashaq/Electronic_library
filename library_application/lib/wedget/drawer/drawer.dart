import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/wedget/text.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/screen/book/libraryMe.dart';
import 'drawerItem.dart';
import 'package:library_application/controllers/user_controller.dart';

class Drawer_app extends StatelessWidget {
  final String userName;
  final String email;
  final String? imageUrl;
  final String role;

  const Drawer_app({
    super.key,
    this.userName = 'non',
    this.email = 'non',
    this.imageUrl,
    this.role = 'user',
  });

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find<UserController>();

    return Drawer(
      child: Container(
        color: const Color.fromARGB(255, 0, 0, 0),
        child: Column(
          children: [
            userName == 'non'
                ? Container(
                    margin: const EdgeInsets.only(top: 30),
                    child: const Icon(
                      Icons.menu_book_outlined,
                      size: 80,
                      color: Colors.blueAccent,
                    ),
                  )
                : UserAccountsDrawerHeader(
                    decoration: BoxDecoration(
                      color: Colors.blue[800],
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                    ),
                    accountEmail: TextCustme(text: email),
                    accountName: TextCustme(text: userName),
                    currentAccountPicture: CircleAvatar(
                      backgroundColor: Colors.white,
                      backgroundImage: imageUrl != null && imageUrl!.isNotEmpty
                          ? NetworkImage(imageUrl!)
                          : null,
                      child: imageUrl == null || imageUrl!.isEmpty
                          ? const Icon(Icons.person,
                              size: 50, color: Colors.blueAccent)
                          : null,
                    ),
                  ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 10),
                children: [
                  if (role == 'admin')
                    DrawerItem(
                      icon: Icons.admin_panel_settings,
                      titel: "الإدارة",
                      onpres: () => Get.toNamed(AppRoutes.adminDashboard),
                    ),
                  DrawerItem(
                    icon: Icons.favorite,
                    titel: "المفضلة",
                    onpres: () => Get.to(() => const LibraryMe(initialTabIndex: 1)),
                  ),
                  DrawerItem(
                    icon: Icons.download,
                    titel: "الكتب المحملة",
                    onpres: () => Get.toNamed(AppRoutes.library),
                  ),
                  DrawerItem(
                    icon: Icons.info,
                    titel: "حولنا",
                    onpres: () => Get.toNamed(AppRoutes.about),
                  ),
                  DrawerItem(
                    icon: Icons.security,
                    titel: "سياسة الخصوصية",
                    onpres: () => Get.toNamed(AppRoutes.privacy),
                  ),
                  DrawerItem(
                    icon: Icons.share,
                    titel: "مشاركة التطبيق",
                    onpres: () => Get.toNamed(AppRoutes.home),
                  ),
                  DrawerItem(
                    icon: Icons.login,
                    titel: "تسجيل الدخول",
                    onpres: () => Get.toNamed(AppRoutes.signup),
                  ),
                  DrawerItem(
                    icon: Icons.exit_to_app,
                    titel: "تسجيل الخروج",
                    onpres: () => userController.logout(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
