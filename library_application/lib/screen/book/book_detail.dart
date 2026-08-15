import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/api/models/category_book_model.dart';
import 'package:library_application/controllers/book_controller.dart';
import 'package:library_application/controllers/category_controller.dart';
import 'package:library_application/api/services/user_session.dart';
import 'package:library_application/api/services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class BookDetail extends StatefulWidget {
  final Book book;
  final bool cameFromLibrary;

  const BookDetail({
    super.key,
    required this.book,
    this.cameFromLibrary = false,
  });

  @override
  State<BookDetail> createState() => _BookDetailState();
}

class _BookDetailState extends State<BookDetail> {
  final BookController _bookController = Get.find<BookController>();
  final CategoryController _categoryController = Get.find<CategoryController>();
  final UserSession _userSession = Get.find<UserSession>();
  final ApiService _apiService = Get.find<ApiService>();

  final RxnString categoryName = RxnString();
  final RxBool loadingFavorite = false.obs;
  final RxBool loadingDownload = false.obs;
  final RxBool loadingRead = false.obs;
  final Rxn<BookDetailsModel> detailsModel = Rxn<BookDetailsModel>();

  String get token => _userSession.tokenValue;

  @override
  void initState() {
    super.initState();
    fetchCategoryName();
    fetchBookDetails();
  }

  Future<void> fetchCategoryName() async {
    try {
      final name = await _categoryController.getCategoryNameById(widget.book.categoryId);
      categoryName.value = name;
    } catch (_) {
      categoryName.value = 'غير معروف';
    }
  }

  Future<void> fetchBookDetails() async {
    try {
      final details = await _apiService.getBookDetails(widget.book.id);
      detailsModel.value = details;
    } catch (_) {
      Get.snackbar('خطأ', 'فشل جلب تفاصيل الكتاب');
    }
  }

  Future<void> addToFavorites() async {
    if (token.isEmpty) {
      Get.snackbar('تنبيه', 'يجب تسجيل الدخول أولاً');
      return;
    }
    if (loadingFavorite.value) return;
    loadingFavorite.value = true;
    try {
      await _bookController.addToFavorites(token, widget.book.id);
    } finally {
      loadingFavorite.value = false;
    }
  }

  Future<void> addToDownloads() async {
    if (token.isEmpty) {
      Get.snackbar('تنبيه', 'يجب تسجيل الدخول لتحميل الكتاب');
      return;
    }
    if (loadingDownload.value) return;
    loadingDownload.value = true;
    try {
      await _bookController.addDownload(token, widget.book.id);
    } finally {
      loadingDownload.value = false;
    }
  }

  Future<void> readBook() async {
    final pdfUrl = (detailsModel.value?.pdfUrl ?? '').trim();
    if (pdfUrl.isEmpty) {
      Get.snackbar('خطأ', 'لا يوجد ملف PDF لهذا الكتاب');
      return;
    }
    if (loadingRead.value) return;
    loadingRead.value = true;
    try {
      final uri = Uri.tryParse(pdfUrl);
      if (uri == null || !await canLaunchUrl(uri)) {
        Get.snackbar('خطأ', 'تعذر فتح رابط الـ PDF');
        return;
      }
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء فتح الكتاب');
    } finally {
      loadingRead.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الكتاب'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'المؤلف: ${book.author?.trim().isNotEmpty == true ? book.author!.trim() : 'غير محدد'}',
                    ),
                    const SizedBox(height: 8),
                    Obx(() => Text(
                      'الفئة: ${categoryName.value ?? 'جارٍ التحميل...'}',
                    )),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  book.coverUrl,
                  height: 180,
                  width: 130,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      width: 130,
                      color: Colors.grey[300],
                      child: const Icon(Icons.book, size: 60, color: Colors.grey),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          Obx(() {
            if (detailsModel.value != null) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (detailsModel.value!.description?.trim().isNotEmpty == true)
                    Text('الوصف: ${detailsModel.value!.description!.trim()}'),
                  if (detailsModel.value!.size?.trim().isNotEmpty == true)
                    Text('الحجم: ${detailsModel.value!.size!.trim()}'),
                  if (detailsModel.value!.pages != null && detailsModel.value!.pages! > 0)
                    Text('عدد الصفحات: ${detailsModel.value!.pages}'),
                  if (detailsModel.value!.rating?.trim().isNotEmpty == true)
                    Text('التقييم: ${detailsModel.value!.rating!.trim()}'),
                ],
              );
            } else {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }
          }),

          const SizedBox(height: 24),

          Obx(() => ElevatedButton(
            onPressed: loadingRead.value ? null : readBook,
            child: loadingRead.value
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Text('قراءة'),
          )),
          if (!widget.cameFromLibrary) ...[
            Obx(() => ElevatedButton(
              onPressed: loadingFavorite.value ? null : addToFavorites,
              child: loadingFavorite.value
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('إضافة إلى المفضلة'),
            )),
            Obx(() => ElevatedButton(
              onPressed: loadingDownload.value ? null : addToDownloads,
              child: loadingDownload.value
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('تحميل'),
            )),
          ],
        ],
      ),
    );
  }
}

