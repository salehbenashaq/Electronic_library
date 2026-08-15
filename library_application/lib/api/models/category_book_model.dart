class Category {
  final int id;
  final String name;

  Category({required this.id, required this.name});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id_category'],
      name: json['name'],
    );
  }
}


class Book {
  final int id;
  final String title;
  final int categoryId;
  final String coverUrl;
  final String? author;

  Book({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.coverUrl,
    this.author,
  });

  factory Book.empty() {
    return Book(
      id: 0,
      title: '',
      categoryId: 0,
      coverUrl: '',
      author: '',
    );
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id_book'],
      title: json['title'],
      categoryId: json['category_id'],
      coverUrl: json['cover_url'],
      author: json['author'],
    );
  }
}




class BookDetailsModel {
  final String? pdfUrl;
  final String? size;
  final String? rating;
  final String? description;
  final int? pages;

  BookDetailsModel({
    this.pdfUrl,
    this.size,
    this.rating,
    this.description,
    this.pages,
  });

  factory BookDetailsModel.fromJson(Map<String, dynamic> json) {
    return BookDetailsModel(
      pdfUrl: json['pdf_url'],
      size: json['size'],
      rating: json['rating'],
      description: json['description'],
      pages: json['pages'],
    );
  }
}