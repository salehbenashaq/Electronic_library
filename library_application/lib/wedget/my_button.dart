import 'package:flutter/material.dart';
import 'package:library_application/wedget/text.dart';

class MyButton extends StatelessWidget {
  const MyButton(
      {super.key, required this.color,
      required this.title,
      required this.onPressed,
      this.minWidth = 200,  this.colorText=Colors.white});

  final Color color;
  final Color colorText;
  final String title;
  final VoidCallback onPressed;
  final double minWidth;
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Material(
        elevation: 5,
        color: color,
        borderRadius: BorderRadius.circular(10),
        child: MaterialButton(
          onPressed: onPressed,
          minWidth: minWidth,
          height: 42,
          child: TextCustme(
            text: title,
            color: colorText,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
