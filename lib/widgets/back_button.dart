import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class SnoutBackButton extends StatelessWidget {
  const SnoutBackButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed ?? () => context.pop(),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        backgroundColor: AppColors.accentBrown,
        foregroundColor: AppColors.textOnDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: AppColors.borderSoft, width: 1.4),
        ),
      ),
      icon: const Icon(Icons.arrow_back_rounded, size: 18),
      label: Text('VOLTAR', style: AppTextStyles.fieldLabel),
    );
  }
}
