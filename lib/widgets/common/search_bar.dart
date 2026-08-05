import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';

/// شريط البحث المخصص - Search Bar Widget
class SearchBarWidget extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  final String? hintText;
  final String? currentValue;

  const SearchBarWidget({
    super.key,
    required this.onChanged,
    this.onClear,
    this.hintText,
    this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText ?? AppConstants.searchHint,
          prefixIcon: const Icon(Icons.search, color: AppTheme.primaryColor),
          suffixIcon: (currentValue != null && currentValue!.isNotEmpty)
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: onClear,
                )
              : null,
        ),
      ),
    );
  }
}
