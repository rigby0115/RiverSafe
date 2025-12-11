import 'package:flutter/material.dart';

class PostInputField extends StatelessWidget {
  final String hintText;
  final int maxLength;
  final int maxLines;
  final TextEditingController controller;

  const PostInputField({
    super.key,
    required this.hintText,
    required this.maxLength,
    this.maxLines = 1,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E2C), // Fondo oscuro
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white24),
          ),
          child: TextField(
            controller: controller,
            maxLength: maxLength,
            maxLines: maxLines,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(color: Colors.white38),
              border: InputBorder.none,
              counterStyle: const TextStyle(color: Colors.white54), // Estilo del contador 0/50
            ),
          ),
        ),
      ],
    );
  }
}