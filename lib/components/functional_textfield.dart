import 'package:flutter/material.dart';

class FunctionalTextfield extends StatelessWidget {
  final String formTextFieldText;
  final bool readOnly;

  const FunctionalTextfield({
    super.key,
    required this.formTextFieldText,
    this.readOnly = false,
    required this.icon,
  });
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        readOnly: readOnly,

        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          hintText: formTextFieldText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide(
              color: Colors.grey.shade400,
              style: BorderStyle.solid,
              width: 2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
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
