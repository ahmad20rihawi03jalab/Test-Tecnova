import 'package:flutter/material.dart';

class TextFieldStudent extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool isValidator;

  const TextFieldStudent({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    this.isValidator = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 15),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(
                color: Color.fromARGB(255, 3, 110, 197),
                width: 1.5,
              ),
            ),

            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(
                color: Color.fromARGB(255, 176, 17, 5),
                width: 1.5,
              ),
            ),
            prefixIcon: Icon(icon),
          ),
          validator: isValidator
              ? (value) => value == null || value.isEmpty
                    ? "الرجاء إدخال $label"
                    : null
              : null,
        ),
      ],
    );
  }
}
