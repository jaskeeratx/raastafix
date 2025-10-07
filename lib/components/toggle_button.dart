import 'package:flutter/material.dart';

class ToggleButtonIcon extends StatelessWidget {
  final String toggleButtonText;
  final IconData toggleButtonIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const ToggleButtonIcon({
    super.key,
    required this.toggleButtonText,
    required this.toggleButtonIcon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.black : Colors.white,
        side: const BorderSide(color: Colors.black),
      ),
      icon: Icon(
        toggleButtonIcon,
        color: isSelected ? Colors.white : Colors.black,
      ),
      label: Text(
        toggleButtonText,
        style: TextStyle(color: isSelected ? Colors.white : Colors.black),
      ),
    );
  }
}
