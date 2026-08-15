import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:library_application/core/routes/app_routes.dart';
import 'package:library_application/utils/navigation_helper.dart';

class AdminAddCategoryPage extends StatefulWidget {
  const AdminAddCategoryPage({super.key});

  static const screenRoute = AppRoutes.adminAddCategory;

  @override
  State<AdminAddCategoryPage> createState() => _AdminAddCategoryPageState();
}

class _AdminAddCategoryPageState extends State<AdminAddCategoryPage> {
  final _formKey = GlobalKey<FormState>();
  String? categoryName;
  bool isLoading = false;

  Future<List<Map<String, dynamic>>> fetchCategories() async {
    final response = await Supabase.instance.client
        .from('categories')
        .select()
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> addCategory() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isLoading = true);
    try {
      final response = await Supabase.instance.client.from('categories').insert({
        'name': categoryName,
        'created_at': DateTime.now().toIso8601String(),
      });
      if (response != null) {
        showError('فشل إضافة الفئة');
        return;
      }
      showSnack('تمت إضافة الفئة بنجاح');
      _formKey.currentState!.reset();
      categoryName = null;
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> deleteCategory(int id) async {
    await Supabase.instance.client
        .from('categories')
        .delete()
        .match({'id_category': id});
    showSnack('تم حذف الفئة');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة الفئات (أدمن)')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: 'اسم الفئة'),
                            validator: (v) =>
                                v == null || v.isEmpty ? 'مطلوب' : null,
                            onChanged: (v) => categoryName = v,
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: addCategory,
                          child: const Text('إضافة'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: FutureBuilder<List<Map<String, dynamic>>>(
                      future: fetchCategories(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const Center(child: Text('لا توجد فئات حالياً'));
                        }
                        final categories = snapshot.data!;
                        return ListView.builder(
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            final cat = categories[index];
                            return ListTile(
                              title: Text(cat['name'] ?? ''),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => deleteCategory(cat['id_category']),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
