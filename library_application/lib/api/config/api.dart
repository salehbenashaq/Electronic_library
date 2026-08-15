 


class Api {
  static const String baseUrl = 'http://192.168.1.107/library_api/public/api';

  // AUTH
  static const String login = '$baseUrl/login';
  static const String register = '$baseUrl/register';

  // PUBLIC
  static const String categories = '$baseUrl/categories';
  static const String books = '$baseUrl/books';

  // USER
  static const String favorites = '$baseUrl/favorites';
  static const String downloads = '$baseUrl/downloads';
}