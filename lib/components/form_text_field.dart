import 'package:flutter/material.dart';

class FormTextField extends StatelessWidget {
  final String formTextFieldText;
  final bool readOnly;
  final bool showIcon; // 🔹 decides if icon is visible
  final IconData? icon; // 🔹 optional custom icon
  final bool showText; // 🔹 controls text visibility
  final int? height;

  const FormTextField({
    super.key,
    required this.formTextFieldText,
    this.readOnly = false,
    this.showIcon = false,
    this.icon,
    this.showText = true,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        readOnly: readOnly,
        decoration: InputDecoration(
          hintText: showText ? formTextFieldText : null, // 🟢 only show if true
          prefixIcon: showIcon
              ? Icon(icon) // 🟢 custom or default icon
              : null,
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey.shade400,
              style: BorderStyle.solid,
              width: 2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey.shade400,
              style: BorderStyle.solid,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
