import 'package:flutter/material.dart';
import 'package:raastafix/utils/text_style.dart';

class FormTitle extends StatelessWidget {
  final String titleText;
  const FormTitle({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Text(titleText, style: AppTextStyles.formTitle),
    );
  }
}
