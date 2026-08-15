import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/screen/book/bookHome.dart';
import 'package:library_application/screen/category/categories.dart';
import 'package:library_application/wedget/drawer/drawer.dart';
import 'package:library_application/api/services/user_session.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final UserSession _userSession = Get.find<UserSession>();
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final route = Get.currentRoute;
    if (route == AppRoutes.categories) selectedIndex = 1;

    final List<Widget> screens = [
      const Bookhome(searchQuery: ''),
      const Categorie(),
    ];

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFE3F2FD),
            Color(0xFFBBDEFB),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        drawer: Obx(() => Drawer_app(
          userName: _userSession.userName.value ?? 'مستخدم',
          email: _userSession.email.value ?? '',
          imageUrl: _userSession.imageUrl.value,
          role: _userSession.role.value,
        )),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF42A5F5),
                  Color(0xFF1E88E5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              titleSpacing: 0,
              title: Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      height: 40,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'ابحث عن كتاب...',
                          hintStyle: const TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: const Color(0xFF2196F3),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.search, color: Colors.white),
                            onPressed: () {},
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: screens[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          onTap: (index) {
            if (index == 2) {
              Get.toNamed(AppRoutes.library);
            } else if (index == 0) {
              Get.offAllNamed(AppRoutes.home);
            } else {
              Get.offAllNamed(AppRoutes.categories);
            }
          },
          backgroundColor: const Color(0xFF1E88E5),
          selectedItemColor: const Color.fromARGB(255, 5, 52, 240),
          unselectedItemColor: Colors.white,
          currentIndex: selectedIndex,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: 'الأقسام',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'مكتبتي',
            ),
          ],
        ),
      ),
    );
  }
}
