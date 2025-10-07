import 'package:flutter/material.dart';

class FormCategoryChip extends StatelessWidget {
  final String chipText;
  final bool isSelected;
  final VoidCallback onTap;

  const FormCategoryChip({
    super.key,
    required this.chipText,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // handle tap interaction
      child: Chip(
        label: Text(
          chipText,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: isSelected ? const Color(0xFFBB0000) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: isSelected ? const Color(0xFFBB0000) : Colors.grey,
            width: 1.2,
          ),
        ),
      ),
    );
  }
}
