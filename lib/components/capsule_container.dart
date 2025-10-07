import 'package:flutter/material.dart';
import 'package:raastafix/utils/text_style.dart';

class CapsuleContainer extends StatelessWidget {
  const CapsuleContainer({
    super.key,
    required this.postCategoryColor,
    required this.postCategoryText,
  });

  final Color postCategoryColor;
  final String postCategoryText;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: postCategoryColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
        child: Row(
          children: [
            Text(
              postCategoryText,
              style: AppTextStyles.statusCardLabel.copyWith(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
