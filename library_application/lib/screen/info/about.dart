import 'package:flutter/material.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/wedget/text.dart';

class About extends StatelessWidget {
  const About({super.key});

  static const screenRoute = AppRoutes.about;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            "حولنا",
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        backgroundColor: Colors.blue[900],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 20),
                _buildAppDescription(),
                const SizedBox(height: 20),
                _buildFeaturesSection(),
                const SizedBox(height: 20),
                _buildMissionVision(),
                const SizedBox(height: 20),
                _buildFooter(),
              ],
            ),
          )
        ],
      ),
    );
  }
}

Widget _buildHeader() {
  return Center(
    child: Column(
      children: [
        const CircleAvatar(
          backgroundImage: AssetImage("assets/images/logo.png"),
          radius: 100,
        ),
        const SizedBox(height: 10),
        TextCustme(
          text: 'مكتبة اقرإ لنرتقي الإلكترونية',
          fontSize: 24,
          color: Colors.blue[900]!,
        ),
      ],
    ),
  );
}

Widget _buildAppDescription() {
  return TextCustme(
    text:
        'تطبيق اقرأ لنرتقي الإلكترونية هو منصة متكاملة تهدف إلى توفير آلاف الكتب الإلكترونية بمختلف المجالات، لتسهيل الوصول إلى المعرفة ودعم عادة القراءة لدى الجميع.',
    fontSize: 19,
    color: Colors.blue[900]!,
  );
}

Widget _buildFeaturesSection() {
  return Column(
    children: [
      Center(
        child: TextCustme(
          text: 'ميزات التطبيق',
          fontSize: 20,
          color: Colors.blue[900]!,
        ),
      ),
      const SizedBox(height: 10),
      _buildFeatureItem(Icons.book, 'آلاف الكتب الإلكترونية'),
      _buildFeatureItem(Icons.download, 'تنزيل الكتب للقراءة دون اتصال'),
      _buildFeatureItem(Icons.favorite, 'إضافة الكتب إلى المفضلة'),
      _buildFeatureItem(Icons.search, 'بحث متقدم عن الكتب'),
    ],
  );
}

Widget _buildFeatureItem(IconData icon, String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 10),
        TextCustme(text: text, fontSize: 19, color: Colors.blue[900]!),
      ],
    ),
  );
}

Widget _buildMissionVision() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextCustme(
        text: 'رسلتنا ورؤيتنا',
        fontSize: 24,
        color: Colors.blue[900]!,
      ),
      const SizedBox(height: 10),
      TextCustme(
        text:
            'رسلتنا: جعل المعرفة في متناول الجميع من خلال توفير كتب إلكترونية بجودة عالية وبأسعار مناسبة.',
        fontSize: 18,
        color: Colors.blue[900]!,
      ),
      const SizedBox(height: 10),
      TextCustme(
        text: 'رؤيتنا: أن نكون المنصة الرائدة في مجال الكتب الإلكترونية في المنطقة.',
        fontSize: 18,
        color: Colors.blue[900]!,
      ),
    ],
  );
}

Widget _buildFooter() {
  return Center(
    child: TextCustme(
        text: 'جميع الحقوق محفوظة © 2023 لمكتبة اقرأ لنرنقي الإلكترونية',
        fontSize: 14,
        color: Colors.blue[500]!),
  );
}
