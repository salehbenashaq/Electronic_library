abstract class AppRoutes {
  static const welcome = '/welcome';
  static const login = '/login';
  static const signup = '/signup';
  static const splash = '/splash';
  static const home = '/home';
  static const books = '/books';
  static const library = '/library';
  static const categories = '/categories';
  static const categoryDetail = '/category-detail';
  static const bookDetail = '/book-detail';
  static const about = '/about';
  static const privacy = '/privacy';
  static const adminDashboard = '/admin-dashboard';
  static const adminAddBook = '/admin-add-book';
  static const adminAddCategory = '/admin-add-category';

  static Map<String, dynamic> get categoryDetailArgs =>
      {'category': '', 'categoryId': ''};

  static Map<String, dynamic> bookDetailArgs(Object book) =>
      {'book': book};
}
