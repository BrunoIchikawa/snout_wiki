import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.isActive,
    required this.onPressed,
    this.compact = false,
  });

  final bool isActive;
  final VoidCallback onPressed;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return IconButton(
        onPressed: onPressed,
        icon: Icon(
          isActive ? Icons.star : Icons.star_border,
          color: isActive ? AppColors.accentAmber : AppColors.mutedText,
        ),
      );
    }

    return TextButton.icon(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        backgroundColor:
            isActive ? AppColors.sectionLevels : AppColors.backgroundGradientTop,
        foregroundColor: AppColors.textOnDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: AppColors.borderSoft),
        ),
      ),
      icon: Icon(
        isActive ? Icons.star : Icons.star_border,
        color: AppColors.textOnDark,
        size: 18,
      ),
      label: Text(
        isActive ? 'Favoritos' : 'Todos',
        style: AppTextStyles.fieldLabel,
      ),
    );
  }
}
