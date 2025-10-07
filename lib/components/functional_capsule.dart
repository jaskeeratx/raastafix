import 'package:flutter/material.dart';
import 'package:raastafix/utils/text_style.dart';

class FunctionalCapsule extends StatelessWidget {
  const FunctionalCapsule({
    super.key,
    required this.postCategoryColor,
    required this.postCategoryText,
    this.icon,
  });

  final Color postCategoryColor;
  final String postCategoryText;
  final icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: postCategoryColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            Text(
              postCategoryText,
              style: AppTextStyles.statusCardLabel.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
