import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:library_application/api/services/user_session.dart';

class UserController extends GetxController {
  static UserController get to => Get.find();

  final UserSession _userSession = Get.find<UserSession>();

  final RxBool isLoading = false.obs;
  final RxBool obscurePassword = true.obs;
  
  final Rxn<File> image = Rxn<File>();
  final ImagePicker picker = ImagePicker();

  // Getters
  String get token => _userSession.tokenValue;
  String get userName => _userSession.userName.value ?? '';
  String get email => _userSession.email.value ?? '';
  String get imageUrl => _userSession.imageUrl.value ?? '';
  String get role => _userSession.role.value;
  bool get isLoggedIn => _userSession.isLoggedIn;

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      image.value = File(pickedFile.path);
    }
  }

  Future<bool> signup({
    required String username,
    required String email,
    required String password,
  }) async {
    if (isLoading.value) return false;
    isLoading.value = true;

    try {
      final signUpRes = await Supabase.instance.client.auth.signUp(
        email: email.trim(),
        password: password.trim(),
      );

      if (signUpRes.user == null) {
        throw Exception('فشل إنشاء المستخدم');
      }

      final uid = signUpRes.user!.id;
      String? userImageUrl;

      if (image.value != null) {
        final extension = image.value!.path.split('.').last.toLowerCase();
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final safeFileName = 'profile_${uid}_$timestamp.$extension';
        final bytes = await image.value!.readAsBytes();

        await Supabase.instance.client.storage
            .from('userimages')
            .uploadBinary(safeFileName, bytes,
                fileOptions: const FileOptions(upsert: true));

        userImageUrl = Supabase.instance.client.storage
            .from('userimages')
            .getPublicUrl(safeFileName);
      }

      await Supabase.instance.client.from('users').insert({
        'id_user': uid,
        'user_name': username.trim(),
        'image_url': userImageUrl ?? '',
        'role': 'user',
      });

      // Update session
      _userSession.setToken(signUpRes.session?.accessToken);
      _userSession.setUserName(username.trim());
      _userSession.setEmail(email.trim());
      _userSession.setImageUrl(userImageUrl ?? '');
      _userSession.setRole('user');

      return true;
    } catch (e) {
      Get.snackbar('خطأ', 'خطأ: ${e.toString()}');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    if (isLoading.value) return false;
    isLoading.value = true;

    try {
      final signInRes = await Supabase.instance.client.auth.signInWithPassword(
        email: email.trim(),
        password: password.trim(),
      );

      if (signInRes.user == null) {
        throw Exception('فشل تسجيل الدخول');
      }

      // Fetch user data from users table
      final userData = await Supabase.instance.client
          .from('users')
          .select()
          .eq('id_user', signInRes.user!.id)
          .single();

      // Update session
      _userSession.setToken(signInRes.session?.accessToken);
      _userSession.setUserName(userData['user_name']?.toString() ?? '');
      _userSession.setEmail(email.trim());
      _userSession.setImageUrl(userData['image_url']?.toString() ?? '');
      _userSession.setRole(userData['role']?.toString() ?? 'user');

      return true;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تسجيل الدخول: ${e.toString()}');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await Supabase.instance.client.auth.signOut();
      _userSession.clearSession();
      image.value = null;
      Get.offAllNamed('/welcome');
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تسجيل الخروج');
    }
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }
}
