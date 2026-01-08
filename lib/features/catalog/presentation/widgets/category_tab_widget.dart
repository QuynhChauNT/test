import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Category Tab Widget for POS
class CategoryTabWidget extends StatelessWidget {
  final String icon;
  final String title;
  final bool isActive;
  final VoidCallback? onTap;

  const CategoryTabWidget({
    Key? key,
    required this.icon,
    required this.title,
    this.isActive = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 26),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.primaryBackground,
          border: isActive
              ? Border.all(color: AppColors.primaryAccent, width: 3)
              : Border.all(color: AppColors.primaryBackground, width: 3),
        ),
        child: Row(
          children: [
            Image.asset(
              icon,
              width: 38,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.primaryText,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
