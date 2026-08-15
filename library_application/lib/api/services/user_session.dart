import 'package:get/get.dart';

class UserSession extends GetxController {
  static UserSession get to => Get.find();

  final RxnString token = RxnString();
  final RxnString userName = RxnString();
  final RxnString email = RxnString();
  final RxnString imageUrl = RxnString();
  final RxString role = 'user'.obs;

  String get tokenValue => token.value ?? '';
  bool get isLoggedIn => token.value != null && token.value!.isNotEmpty;

  void setToken(String? value) => token.value = value;
  void setUserName(String? value) => userName.value = value;
  void setEmail(String? value) => email.value = value;
  void setImageUrl(String? value) => imageUrl.value = value;
  void setRole(String value) => role.value = value;

  void clearSession() {
    token.value = null;
    userName.value = null;
    email.value = null;
    imageUrl.value = null;
    role.value = 'user';
  }
}
