import 'package:flutter/material.dart';
import 'package:raastafix/utils/text_style.dart';

class ActionButton extends StatelessWidget {
  final String actionImage;
  final Color actionColor;
  final String label;

  const ActionButton({
    super.key,
    required this.actionImage,
    required this.label,
    required this.actionColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: actionColor,
          radius: 34.5,
          child: Image.asset(actionImage),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 80, // same width for all labels
          height: 40, // ✅ fixed height so text doesn't push layout
          child: Text(
            label,
            style: AppTextStyles.actionButtonText,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
