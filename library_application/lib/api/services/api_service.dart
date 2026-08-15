import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../config/api.dart';
import '../models/category_book_model.dart';

class ApiService extends GetxService {
  static ApiService get to => Get.find();

  Map<String, String> _headers({String? token}) {
    return {
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<List<Category>> getCategories() async {
    final response = await http.get(
      Uri.parse(Api.categories),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception('فشل جلب الفئات');
    }
  }

  Future<String> getCategoryNameById(int categoryId) async {
    final categories = await getCategories();
    final category = categories.firstWhere(
      (cat) => cat.id == categoryId,
      orElse: () => Category(id: 0, name: 'غير معروف'),
    );
    return category.name;
  }

  Future<List<Book>> getBooks({int page = 1}) async {
    final response = await http.get(
      Uri.parse("${Api.books}?page=$page"),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      if (body is Map<String, dynamic> && body.containsKey('data')) {
        final List booksJson = body['data'];
        return booksJson.map((e) => Book.fromJson(e)).toList();
      }

      if (body is List) {
        return body.map((e) => Book.fromJson(e)).toList();
      }

      throw Exception('شكل البيانات غير متوقع: $body');
    } else {
      throw Exception('فشل جلب الكتب');
    }
  }

  Future<BookDetailsModel> getBookDetails(int bookId) async {
    final response = await http.get(
      Uri.parse("${Api.books}/$bookId"),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = jsonDecode(response.body);
      return BookDetailsModel.fromJson(jsonBody);
    } else {
      throw Exception('فشل جلب تفاصيل الكتاب');
    }
  }

  Future<List<Book>> getFavorites(String token) async {
    final response = await http.get(
      Uri.parse(Api.favorites),
      headers: _headers(token: token),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Book.fromJson(e['book'])).toList();
    } else {
      throw Exception('فشل جلب المفضلة');
    }
  }

  Future<bool> addToFavorites(String token, int bookId) async {
    final response = await http.post(
      Uri.parse(Api.favorites),
      headers: {
        ..._headers(token: token),
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'book_id': bookId}),
    );
    return response.statusCode == 200;
  }

  Future<bool> removeFavorite(String token, int bookId) async {
    final response = await http.delete(
      Uri.parse("${Api.favorites}/$bookId"),
      headers: _headers(token: token),
    );
    return response.statusCode == 200 || response.statusCode == 204;
  }

  Future<List<Book>> getDownloads(String token) async {
    final response = await http.get(
      Uri.parse(Api.downloads),
      headers: _headers(token: token),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Book.fromJson(e['book'])).toList();
    } else {
      throw Exception('فشل جلب التحميلات');
    }
  }

  Future<bool> addDownload(String token, int bookId) async {
    final response = await http.post(
      Uri.parse(Api.downloads),
      headers: _headers(token: token),
      body: {'book_id': bookId.toString()},
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> removeDownload(String token, int bookId) async {
    final response = await http.delete(
      Uri.parse("${Api.downloads}/$bookId"),
      headers: _headers(token: token),
    );
    return response.statusCode == 200 || response.statusCode == 204;
  }
}
