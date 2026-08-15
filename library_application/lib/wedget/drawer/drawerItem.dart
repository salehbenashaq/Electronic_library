import 'package:flutter/material.dart';
import 'package:library_application/wedget/text.dart';

class DrawerItem extends StatelessWidget {
  final String titel;
  final IconData icon;
  final VoidCallback onpres;

  const DrawerItem({
    super.key,
    required this.titel,
    required this.icon,
    required this.onpres,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onpres,
      splashColor: Colors.blue.withOpacity(0.2),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 26, 25, 25),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, size: 26, color: Colors.white),
            const SizedBox(width: 15),
            Expanded(
              child: TextCustme(
                text: titel,
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
