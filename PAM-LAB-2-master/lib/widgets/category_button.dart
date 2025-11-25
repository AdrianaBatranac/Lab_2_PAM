import 'package:flutter/material.dart';

class CategoryButton extends StatelessWidget {
  final String text;
  const CategoryButton(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9.46),
      decoration: BoxDecoration(
        border: Border.all(width: 0.95, color: const Color(0xFF00707E)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF00434C),
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
