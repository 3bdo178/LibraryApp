import 'package:flutter/material.dart';

class CustomTextFormfield extends StatelessWidget {
  const CustomTextFormfield({
    super.key,
    required this.prefixIcon,
    required this.label,
    required this.validator,
    this.suffixIcon,
    required this.controller,
    this.obsecure = false,
  });
  final IconData prefixIcon;
  final String label;
  final IconData? suffixIcon;
  final String? Function(String? value) validator;
  final TextEditingController controller;
  final bool obsecure;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: Icon(
          prefixIcon,
          color: const Color.fromARGB(255, 255, 211, 195),
        ),
        suffixIcon: Icon(
          suffixIcon,
          color: const Color.fromARGB(255, 255, 211, 195),
        ),
        label: Text(
          label,
          style: TextStyle(color: const Color.fromARGB(255, 255, 211, 195)),
        ),
        filled: true,
        fillColor: const Color.fromARGB(255, 182, 62, 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      obscureText: obsecure,
      controller: controller,
      validator: validator,
    );
  }
}
