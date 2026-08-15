import 'dart:io';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:library_application/utils/navigation_helper.dart';

class AdminAddBookPage extends StatefulWidget {
  const AdminAddBookPage({super.key});

  @override
  State<AdminAddBookPage> createState() => _AdminAddBookPageState();
}

class _AdminAddBookPageState extends State<AdminAddBookPage> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String? author, description;
  int? selectedCategoryId;
  String? selectedCategoryName;
  List<Map<String, dynamic>> categories = [];
  String? imageUrl;
  String? fileUrl;
  String? selectedFileName;
  String? selectedImageName;
  File? selectedImageFile;
  File? selectedBookFile;
  bool isLoading = false;

  final TextEditingController deleteController = TextEditingController();
  final TextEditingController editController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    final response = await Supabase.instance.client.from('categories').select();
    if (mounted) {
      setState(() {
        categories = List<Map<String, dynamic>>.from(response);
      });
    }
  }

  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null && mounted) {
      setState(() {
        selectedImageFile = File(result.files.single.path!);
        selectedImageName = result.files.single.name;
      });
    }
  }

  Future<void> pickBookFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.any);
    if (result != null && result.files.single.path != null && mounted) {
      setState(() {
        selectedBookFile = File(result.files.single.path!);
        selectedFileName = result.files.single.name;
      });
    }
  }

  Future<void> addBook() async {
    if (_formKey.currentState?.validate() != true ||
        selectedImageFile == null ||
        selectedBookFile == null ||
        selectedCategoryName == null) {
      showError('تأكد من إدخال جميع الحقول المطلوبة');
      return;
    }

    final foundCategory = categories.firstWhere(
      (cat) => (cat['name'] as String).trim() == selectedCategoryName!.trim(),
      orElse: () => {},
    );
    if (foundCategory.isEmpty || foundCategory['id_category'] == null) {
      showError('الفئة غير موجودة');
      return;
    }

    final catId = foundCategory['id_category'];
    setState(() => isLoading = true);

    try {
      final imageExtension = selectedImageFile!.path.split('.').last.toLowerCase();
      final imageName = 'cover_${DateTime.now().millisecondsSinceEpoch}.$imageExtension';
      final imageBytes = await selectedImageFile!.readAsBytes();
      await Supabase.instance.client.storage
          .from('bookimages')
          .uploadBinary(imageName, imageBytes,
              fileOptions: const FileOptions(upsert: true));
      imageUrl = Supabase.instance.client.storage
          .from('bookimages')
          .getPublicUrl(imageName);

      final fileExtension = selectedBookFile!.path.split('.').last.toLowerCase();
      final fileName = 'book_${DateTime.now().millisecondsSinceEpoch}.$fileExtension';
      final fileBytes = await selectedBookFile!.readAsBytes();
      await Supabase.instance.client.storage
          .from('bookfiles')
          .uploadBinary(fileName, fileBytes,
              fileOptions: const FileOptions(upsert: true));
      fileUrl = Supabase.instance.client.storage
          .from('bookfiles')
          .getPublicUrl(fileName);

      await Supabase.instance.client.from('books').insert({
        'title': title,
        'author': author?.isNotEmpty == true ? author : null,
        'category_id': catId,
        'description': description?.isNotEmpty == true ? description : null,
        'cover_url': imageUrl,
        'pdf_url': fileUrl,
        'created_at': DateTime.now().toIso8601String(),
      });

      showSnack('تمت إضافة الكتاب بنجاح');
      _formKey.currentState?.reset();

      setState(() {
        selectedImageFile = null;
        selectedBookFile = null;
        imageUrl = null;
        fileUrl = null;
        selectedCategoryName = null;
        selectedImageName = null;
        selectedFileName = null;
      });
    } catch (e) {
      showError('خطأ أثناء إضافة الكتاب: $e');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> deleteBook() async {
    final bookTitle = deleteController.text.trim();
    if (bookTitle.isEmpty) return;

    try {
      final book = await Supabase.instance.client
          .from('books')
          .select()
          .eq('title', bookTitle)
          .maybeSingle();

      if (book == null) {
        showError('لم يتم العثور على الكتاب');
        return;
      }

      final coverUrl = book['cover_url'] as String?;
      final pdfUrl = book['pdf_url'] as String?;

      final coverName = coverUrl != null ? Uri.parse(coverUrl).pathSegments.last : null;
      final pdfName = pdfUrl != null ? Uri.parse(pdfUrl).pathSegments.last : null;

      if (coverName != null) {
        await Supabase.instance.client.storage
            .from('bookimages')
            .remove([coverName]);
      }
      if (pdfName != null) {
        await Supabase.instance.client.storage
            .from('bookfiles')
            .remove([pdfName]);
      }

      await Supabase.instance.client
          .from('books')
          .delete()
          .eq('id_book', book['id_book']);

      showSnack('تم حذف الكتاب وكل ملفاته');
      deleteController.clear();
    } catch (e) {
      showError('فشل الحذف: $e');
    }
  }

  Future<void> editBook() async {
    final bookTitle = editController.text.trim();
    if (bookTitle.isEmpty) return;

    final book = await Supabase.instance.client
        .from('books')
        .select()
        .eq('title', bookTitle)
        .maybeSingle();

    if (book == null) {
      showError('لم يتم العثور على الكتاب');
      return;
    }

    await Supabase.instance.client
        .from('books')
        .update({
          if (author != null) 'author': author,
          if (description != null) 'description': description,
          if (imageUrl != null) 'cover_url': imageUrl,
          if (fileUrl != null) 'pdf_url': fileUrl,
        })
        .eq('title', bookTitle);

    showSnack('تم تعديل بيانات الكتاب');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الكتب'),
        backgroundColor: Colors.blue[700],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(labelText: 'عنوان الكتاب'),
                        validator: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
                        onChanged: (v) => title = v,
                      ),
                      TextFormField(
                        decoration:
                            const InputDecoration(labelText: 'اسم المؤلف (اختياري)'),
                        onChanged: (v) => author = v,
                      ),
                      Autocomplete<String>(
                        optionsBuilder: (TextEditingValue textEditingValue) {
                          if (textEditingValue.text == '') {
                            return const Iterable<String>.empty();
                          }
                          return categories
                              .map((cat) => cat['name'] as String)
                              .where((option) => option
                                  .toLowerCase()
                                  .contains(textEditingValue.text.toLowerCase()));
                        },
                        onSelected: (String selection) {
                          setState(() {
                            selectedCategoryName = selection;
                          });
                        },
                        fieldViewBuilder:
                            (context, controller, focusNode, onFieldSubmitted) {
                          controller.text = selectedCategoryName ?? '';
                          return TextFormField(
                            controller: controller,
                            focusNode: focusNode,
                            decoration: const InputDecoration(labelText: 'الفئة'),
                            validator: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
                            onChanged: (v) => selectedCategoryName = v,
                          );
                        },
                      ),
                      TextFormField(
                        decoration: const InputDecoration(labelText: 'الوصف (اختياري)'),
                        maxLines: 5,
                        onChanged: (v) => description = v,
                      ),
                      ElevatedButton(
                        onPressed: pickImage,
                        child: const Text('رفع صورة الكتاب'),
                      ),
                      if (selectedImageFile != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text('صورة مختارة: $selectedImageName'),
                        ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: pickBookFile,
                        child: const Text('رفع ملف الكتاب'),
                      ),
                      if (selectedFileName != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text('ملف مختار: $selectedFileName'),
                        ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: addBook,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[900],
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('إضافة الكتاب', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
