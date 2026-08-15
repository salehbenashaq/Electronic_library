import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/wedget/text.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/api/models/category_book_model.dart';
import 'package:library_application/controllers/book_controller.dart';
import 'package:library_application/api/services/user_session.dart';

class BookCardMyLibrary extends StatefulWidget {
  final Book book;
  final int index;
  final bool downloade;

  const BookCardMyLibrary({
    super.key,
    required this.book,
    required this.index,
    this.downloade = true,
  });

  @override
  State<BookCardMyLibrary> createState() => _BookCardMyLibraryState();
}

class _BookCardMyLibraryState extends State<BookCardMyLibrary> {
  final BookController _bookController = Get.find<BookController>();
  final UserSession _userSession = Get.find<UserSession>();
  final RxBool loading = false.obs;

  Future<void> removeFromDownloads() async {
    if (!_userSession.isLoggedIn) {
      Get.snackbar('تنبيه', 'يجب تسجيل الدخول أولاً');
      return;
    }
    loading.value = true;
    try {
      await _bookController.removeDownload(_userSession.tokenValue, widget.book.id);
    } finally {
      loading.value = false;
    }
  }

  Future<void> removeFromFavorites() async {
    if (!_userSession.isLoggedIn) {
      Get.snackbar('تنبيه', 'يجب تسجيل الدخول أولاً');
      return;
    }
    loading.value = true;
    try {
      await _bookController.removeFavorite(_userSession.tokenValue, widget.book.id);
    } finally {
      loading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(
        AppRoutes.bookDetail,
        arguments: {'book': widget.book, 'cameFromLibrary': true},
      ),
      child: Container(
        width: 150,
        height: 350,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.purple, width: 2),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
              child: Image.network(
                widget.book.coverUrl,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150,
                    color: Colors.grey[800],
                    child: const Icon(Icons.book, size: 50, color: Colors.purple),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    widget.book.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  TextCustme(
                    text: widget.book.author?.isNotEmpty == true
                        ? widget.book.author!
                        : 'غير محدد',
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ],
              ),
            ),
            Obx(() => loading.value
                ? const CircularProgressIndicator()
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: widget.downloade
                        ? [
                            SizedBox(
                              width: 70,
                              height: 40,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                onPressed: removeFromDownloads,
                                child: const Text('حذف',
                                    style: TextStyle(fontSize: 12)),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              width: 70,
                              height: 40,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                                onPressed: () => Get.toNamed(
                                  AppRoutes.bookDetail,
                                  arguments: {'book': widget.book},
                                ),
                                child: const Text('قراءة',
                                    style: TextStyle(fontSize: 12)),
                              ),
                            ),
                          ]
                        : [
                            SizedBox(
                              width: 70,
                              height: 40,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                                onPressed: removeFromFavorites,
                                child: const Text('إزالة',
                                    style: TextStyle(fontSize: 12)),
                              ),
                            ),
                          ],
                  )),
          ],
        ),
      ),
    );
  }
}
