import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/wedget/text.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/wedget/bookcardmylibrary.dart';
import 'package:library_application/controllers/book_controller.dart';
import 'package:library_application/api/services/user_session.dart';

class LibraryMe extends StatefulWidget {
  const LibraryMe({super.key, this.initialTabIndex = 0});

  static const screenRoute = AppRoutes.library;
  final int initialTabIndex;

  @override
  State<LibraryMe> createState() => _LibraryMeState();
}

class _LibraryMeState extends State<LibraryMe> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final BookController _bookController = Get.find<BookController>();
  final UserSession _userSession = Get.find<UserSession>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this, initialIndex: widget.initialTabIndex);
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    if (_userSession.isLoggedIn) {
      await _bookController.fetchDownloads(_userSession.tokenValue);
      await _bookController.fetchFavorites(_userSession.tokenValue);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: Colors.black,
        elevation: 8,
        title: const Center(
          child: TextCustme(
            text: "مكتبتي",
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.amber,
          indicatorWeight: 4.0,
          tabs: const [
            Tab(
              icon: Icon(Icons.download),
              text: 'الكتب المحملة',
            ),
            Tab(
              icon: Icon(Icons.favorite),
              text: 'المفضلة',
            ),
          ],
        ),
        backgroundColor: Colors.blue[900],
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          DownloadedBooksPage(),
          FavoriteBooksPage(),
        ],
      ),
    );
  }
}

class DownloadedBooksPage extends StatelessWidget {
  const DownloadedBooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bookController = Get.find<BookController>();

    return Obx(() {
      if (!bookController.isLoading.value && bookController.downloads.isEmpty) {
        return const Center(
          child: TextCustme(text: 'لا توجد كتب محملة', fontSize: 18),
        );
      }

      if (bookController.isLoading.value && bookController.downloads.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisSpacing: 8,
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          childAspectRatio: 0.5,
        ),
        itemCount: bookController.downloads.length,
        itemBuilder: (context, index) {
          final book = bookController.downloads[index];
          return BookCardMyLibrary(
            book: book,
            downloade: true,
            index: index,
          );
        },
      );
    });
  }
}

class FavoriteBooksPage extends StatelessWidget {
  const FavoriteBooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bookController = Get.find<BookController>();

    return Obx(() {
      if (!bookController.isLoading.value && bookController.favorites.isEmpty) {
        return const Center(
          child: TextCustme(text: 'لا توجد كتب في المفضلة', fontSize: 18),
        );
      }

      if (bookController.isLoading.value && bookController.favorites.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisSpacing: 8,
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          childAspectRatio: 0.5,
        ),
        itemCount: bookController.favorites.length,
        itemBuilder: (context, index) {
          final book = bookController.favorites[index];
          return BookCardMyLibrary(
            book: book,
            downloade: false,
            index: index,
          );
        },
      );
    });
  }
}
