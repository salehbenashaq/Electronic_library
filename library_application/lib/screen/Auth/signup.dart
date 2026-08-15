import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/controllers/user_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  static const screenRoute = AppRoutes.signup;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController identifier = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formState = GlobalKey();

  final UserController _userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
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
              const SizedBox(height: 60),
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
              const SizedBox(height: 40),
              Form(
                key: formState,
                child: Column(
                  children: [
                    TextFormField(
                      controller: identifier,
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
                      validator: (v) =>
                          v!.isEmpty ? 'الحقل فارغ' : null,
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
                      validator: (v) =>
                          v!.isEmpty || v.length < 4 ? 'كلمة السر قصيرة' : null,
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
                          
                          final success = await _userController.login(
                            email: identifier.text.trim(),
                            password: password.text.trim(),
                          );

                          if (success) {
                            Get.offAllNamed(AppRoutes.home);
                          }
                        },
                        child: _userController.isLoading.value
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                                'تسجيل الدخول',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                      ),
                    )),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "نسيت كلمة المرور؟",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text("ليس لديك حساب؟ إنشاء حساب"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
