import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class HeaderBlock extends StatelessWidget {
  const HeaderBlock({super.key, this.totalFiles = 37});

  final int totalFiles;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('SNOUT\'S CASE', style: AppTextStyles.appTitle),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.paper,
            border: Border.all(color: AppColors.borderSoft, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Text(
            'ARQUIVOS INVESTIGATIVOS – DET. JESSICA CAMPOS',
            style: AppTextStyles.sectionTitle,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '• $totalFiles Arquivos na Investigação',
          style: AppTextStyles.smallMuted,
        ),
      ],
    );
  }
}
