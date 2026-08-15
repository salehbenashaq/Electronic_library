import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/controllers/book_controller.dart';

class Bookhome extends StatelessWidget {
  final String searchQuery;

  const Bookhome({super.key, this.searchQuery = ''});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookController>();
    controller.setSearchQuery(searchQuery);
    return const BookGrid();
  }
}

class BookGrid extends StatefulWidget {
  const BookGrid({super.key});

  @override
  State<BookGrid> createState() => _BookGridState();
}

class _BookGridState extends State<BookGrid> {
  final BookController controller = Get.find<BookController>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent) {
        if (controller.hasMore.value) {
          controller.fetchBooks(reset: false);
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final filteredBooks = controller.filteredBooks;

      if (controller.isLoading.value && controller.books.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      if (filteredBooks.isEmpty && !controller.isLoading.value) {
        return const Center(child: Text('لا توجد كتب حالياً'));
      }

      return GridView.builder(
        controller: _scrollController,
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
          childAspectRatio: 0.62,
        ),
        itemCount: filteredBooks.length,
        itemBuilder: (context, index) {
          final book = filteredBooks[index];
          return InkWell(
            onTap: () {
              Get.toNamed(
                AppRoutes.bookDetail,
                arguments: {'book': book, 'cameFromLibrary': false},
                preventDuplicates: false,
              );
            },
            child: Card(
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: book.coverUrl.isNotEmpty
                        ? Image.network(
                            book.coverUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.book, size: 40);
                            },
                          )
                        : const Icon(Icons.book, size: 40),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(255, 235, 237, 241),
                          Color.fromARGB(255, 120, 183, 228),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Text(
                            book.author?.isNotEmpty == true
                                ? book.author!
                                : 'غير محدد',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[700],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
