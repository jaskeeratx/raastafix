import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:raastafix/utils/text_style.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.width,
    required this.height,
    required this.text,
    required this.color,
    required this.onTap,
  });

  final double width;
  final double height;
  final String text;
  final Color color;
  final OnTap onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // 👈 curved corners
          ),
        ),
        minimumSize: WidgetStateProperty.all(
          Size(width * 0.9, height * 0.065), // 👈 button width & height
        ),
        backgroundColor: WidgetStatePropertyAll(color),
      ),
      onPressed: () {
        onTap;
      },
      child: Text(
        text,
        style: AppTextStyles.appBarTitle.copyWith(color: Colors.white),
      ),
    );
  }
}
