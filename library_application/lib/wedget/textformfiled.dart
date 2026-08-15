import 'package:flutter/material.dart';
import 'package:library_application/wedget/text.dart';

class TextForm extends StatelessWidget {
  final TextEditingController controller;
  final String hinttext;
  final String title;
  final String? Function(String?)? validator;
  const TextForm({
    super.key,
    required this.controller,
    required this.hinttext,
    required this.title,
    this.validator,
  });
  String? defaultValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'الحقل فارغ';
    }
    
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [

        TextCustme(text: title,color: Colors.white,fontSize: 20,),
        
       
        TextFormField(
          textAlign: TextAlign.end,
          controller: controller,
          validator: validator ?? defaultValidator,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: hinttext,
            hintStyle: const TextStyle(
                fontSize: 14, color: Color.fromARGB(255, 107, 106, 106)),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 2, horizontal: 25),
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50),
              borderSide: const BorderSide(color: Colors.grey),
            ),
          ),
        ),
       
      ],
    );
  }
}
