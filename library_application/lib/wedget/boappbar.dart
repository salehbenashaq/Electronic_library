import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/wedget/text.dart';
import 'package:library_application/core/routes/app_routes.dart';

class BoAppBar extends StatefulWidget {
  const BoAppBar({super.key});

  @override
  State<BoAppBar> createState() => _BoAppBarState();
}

class _BoAppBarState extends State<BoAppBar> {
  bool iscat = false;
  bool ishome = true;
  bool isme = false;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.blue[900],
      shape: const CircularNotchedRectangle(),
      notchMargin: 5.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              if (!isme) {
                Get.toNamed(AppRoutes.library);
                setState(() {
                  isme = true;
                  ishome = false;
                  iscat = false;
                });
              }
            },
            child: TextCustme(
                text: "مكتبتي",
                fontSize: 20,
                color: isme ? Colors.orange : Colors.white),
          ),
          InkWell(
            onTap: () {
              if (!iscat) {
                Get.toNamed(AppRoutes.categories);
                setState(() {
                  isme = false;
                  ishome = false;
                  iscat = true;
                });
              }
            },
            child: TextCustme(
                text: "الاقسام",
                fontSize: 20,
                color: iscat ? Colors.orange : Colors.white),
          ),
          InkWell(
            onTap: () {
              if (!ishome) {
                Get.toNamed(AppRoutes.home);
                setState(() {
                  ishome = true;
                  iscat = false;
                  isme = false;
                });
              }
            },
            child: TextCustme(
                text: "الرئيسية",
                fontSize: 20,
                color: ishome ? Colors.orange : Colors.white)),
        ],
      ),
    );
  }
}