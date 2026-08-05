import 'package:flutter/material.dart';
import '../../utils/theme.dart';

/// Chip التصنيف - Category Chip Widget
class CategoryChip extends StatelessWidget {
  final String label;
  final String icon;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text('$icon $label'),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: const Color(0xFFE8F5E9),
        labelStyle: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 13,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected ? AppTheme.primaryColor : AppTheme.textColor,
        ),
      ),
    );
  }
}
