import 'package:flutter/material.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/wedget/text.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  static const screenRoute = AppRoutes.privacy;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        title: const Text(
          'سياسة الخصوصية',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: TextCustme(
                    text: 'مقدمة',
                    color: Colors.blue[900]!,
                    fontSize: 25,
                  ),
                ),
                const SizedBox(height: 10),
                TextCustme(
                  text:
                      'نحن في تطبيق مكتبتنا الإلكترونية نحرص على خصوصيتك. تشرح هذه السياسة كيفية جمعنا لبياناتك الشخصية واستخدامها وحمايتها.',
                  color: Colors.blue[900]!,
                  fontSize: 18,
                ),
                const Divider(),
                const SizedBox(height: 20),
                Center(
                  child: TextCustme(
                    text: 'البيانات التي نجمعها',
                    color: Colors.blue[900]!,
                    fontSize: 25,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.right,
                  '- البيانات الشخصية: الاسم، البريد الإلكتروني، رقم الهاتف.\n'
                  '- بيانات الاستخدام: تاريخ التصفح، الكتب التي تمت مشاهدتها.\n'
                  '- بيانات الدفع: في حالة شراء الكتب.\n'
                  '- بيانات الجهاز: نوع الجهاز، نظام التشغيل، عنوان IP.',
                  style: TextStyle(
                      color: Colors.blue[900],
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),
                const Divider(),
                const SizedBox(height: 20),
                Center(
                  child: TextCustme(
                    text: 'كيف نستخدم البيانات',
                    color: Colors.blue[900]!,
                    fontSize: 25,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '- تحسين تجربة المستخدم.\n'
                  '- تخصيص المحتوى وعرض الكتب المقترحة.\n'
                  '- معالجة عمليات الدفع.\n'
                  '- إرسال تحديثات وعروض خاصة.',
                  style: TextStyle(
                      color: Colors.blue[900],
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),
                const Divider(),
                const SizedBox(height: 20),
                Center(
                  child: TextCustme(
                    text: 'اتصل بنا',
                    color: Colors.blue[900]!,
                    fontSize: 25,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'لأي استفسارات حول سياسة الخصوصية، يمكنك التواصل معنا عبر:\n'
                  '- البريد الإلكتروني: privacy@library.com\n'
                  '- رقم الهاتف: +967775612954',
                  style: TextStyle(
                      color: Colors.blue[900],
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
