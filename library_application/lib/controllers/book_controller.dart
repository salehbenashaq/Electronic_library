import 'package:get/get.dart';
import 'package:library_application/api/models/category_book_model.dart';
import 'package:library_application/api/services/api_service.dart';

class BookController extends GetxController {
  static BookController get to => Get.find();

  final ApiService _apiService = Get.find<ApiService>();

  final RxList<Book> books = <Book>[].obs;
  final RxList<Book> favorites = <Book>[].obs;
  final RxList<Book> downloads = <Book>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasMore = true.obs;
  final RxInt currentPage = 1.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  Future<void> fetchBooks({bool reset = true}) async {
    if (isLoading.value) return;
    
    if (reset) {
      currentPage.value = 1;
      hasMore.value = true;
      books.clear();
    }

    isLoading.value = true;

    try {
      final newBooks = await _apiService.getBooks(page: currentPage.value);
      if (reset) {
        books.assignAll(newBooks);
      } else {
        books.addAll(newBooks);
      }
      currentPage.value++;
      if (newBooks.isEmpty) hasMore.value = false;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل جلب الكتب');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchFavorites(String token) async {
    if (token.isEmpty) {
      favorites.clear();
      return;
    }

    try {
      final favBooks = await _apiService.getFavorites(token);
      favorites.assignAll(favBooks);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل جلب المفضلة');
    }
  }

  Future<void> fetchDownloads(String token) async {
    if (token.isEmpty) {
      downloads.clear();
      return;
    }

    try {
      final downloadedBooks = await _apiService.getDownloads(token);
      downloads.assignAll(downloadedBooks);
    } catch (e) {
      Get.snackbar('خطأ', 'فشل جلب التحميلات');
    }
  }

  Future<bool> addToFavorites(String token, int bookId) async {
    try {
      final success = await _apiService.addToFavorites(token, bookId);
      if (success) {
        await fetchFavorites(token);
        Get.snackbar('نجاح', 'تمت الإضافة إلى المفضلة');
      }
      return success;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل العملية');
      return false;
    }
  }

  Future<bool> removeFavorite(String token, int bookId) async {
    try {
      final success = await _apiService.removeFavorite(token, bookId);
      if (success) {
        await fetchFavorites(token);
        Get.snackbar('نجاح', 'تمت الإزالة من المفضلة');
      }
      return success;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل العملية');
      return false;
    }
  }

  Future<bool> addDownload(String token, int bookId) async {
    try {
      final success = await _apiService.addDownload(token, bookId);
      if (success) {
        await fetchDownloads(token);
        Get.snackbar('نجاح', 'تم تحميل الكتاب');
      }
      return success;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل التحميل');
      return false;
    }
  }

  Future<bool> removeDownload(String token, int bookId) async {
    try {
      final success = await _apiService.removeDownload(token, bookId);
      if (success) {
        await fetchDownloads(token);
        Get.snackbar('نجاح', 'تمت إزالة الكتاب من التحميلات');
      }
      return success;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل العملية');
      return false;
    }
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }

  List<Book> get filteredBooks {
    if (searchQuery.value.isEmpty) {
      return books;
    }
    return books.where((book) {
      return book.title.toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }
}
