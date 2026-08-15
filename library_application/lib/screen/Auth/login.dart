import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/controllers/user_controller.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  static const screenRoute = AppRoutes.login;

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController username = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formState = GlobalKey();

  final UserController _userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 40),
            Center(
              child: Text(
                "مكتبة اقرأ لترتقي",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Obx(() => Center(
              child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (_) => SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.camera_alt),
                            title: const Text('الكاميرا'),
                            onTap: () {
                              _userController.pickImage(ImageSource.camera);
                              Get.back();
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.photo),
                            title: const Text('المعرض'),
                            onTap: () {
                              _userController.pickImage(ImageSource.gallery);
                              Get.back();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: _userController.image.value != null 
                      ? FileImage(_userController.image.value!) 
                      : null,
                  child: _userController.image.value == null
                      ? const Icon(Icons.person, size: 60, color: Colors.grey)
                      : null,
                ),
              ),
            )),
            const SizedBox(height: 10),
            Center(
              child: Text(
                'أضف صورتك الشخصية',
                style: TextStyle(color: Colors.blue[900]),
              ),
            ),
            const SizedBox(height: 20),
            Form(
              key: formState,
              child: Column(
                children: [
                  TextFormField(
                    controller: username,
                    decoration: InputDecoration(
                      labelText: "اسم المستخدم",
                      hintText: "ادخل اسم المستخدم",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (v) {
                      if (v!.isEmpty) {
                        return 'الرجاء إدخال اسم المستخدم';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: email,
                    decoration: InputDecoration(
                      labelText: "البريد الإلكتروني",
                      hintText: "ادخل بريدك الإلكتروني",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (v) {
                      if (v!.isEmpty) {
                        return 'الرجاء إدخال البريد الإلكتروني';
                      } else if (!v.endsWith('.com') || !v.contains('@')) {
                        return 'البريد الإلكتروني غير صحيح';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Obx(() => TextFormField(
                    controller: password,
                    obscureText: _userController.obscurePassword.value,
                    decoration: InputDecoration(
                      labelText: "كلمة السر",
                      hintText: "ادخل كلمة السر",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _userController.obscurePassword.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.blue[900],
                        ),
                        onPressed: () {
                          _userController.togglePasswordVisibility();
                        },
                      ),
                    ),
                    validator: (v) => v!.length < 6 ? 'كلمة السر قصيرة' : null,
                  )),
                  const SizedBox(height: 30),
                  Obx(() => SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _userController.isLoading.value ? null : () async {
                        if (!formState.currentState!.validate()) return;
                        
                        final success = await _userController.signup(
                          username: username.text.trim(),
                          email: email.text.trim(),
                          password: password.text.trim(),
                        );

                        if (success) {
                          Get.offAllNamed(AppRoutes.home);
                        }
                      },
                      child: _userController.isLoading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'تسجيل حساب جديد',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16),
                            ),
                    ),
                  )),
                  TextButton(
                    onPressed: () => Get.back(),
                    child: const Text('لديك حساب؟ تسجيل الدخول'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
