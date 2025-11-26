import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/models/case_file.dart';
import 'favorite_button.dart';

class CaseCard extends StatelessWidget {
  const CaseCard({
    super.key,
    required this.caseFile,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  final CaseFile caseFile;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderSoft),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.description_outlined,
                    color: AppColors.accentBrown),
                const Spacer(),
                FavoriteButton(
                  isActive: caseFile.isFavorite,
                  onPressed: onFavoriteToggle,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.borderSoft, width: 1.2),
              ),
              child: Row(
                children: [
                  Text('CASO Nº ', style: AppTextStyles.fieldLabel),
                  Expanded(
                    child: Text(
                      caseFile.code,
                      style: AppTextStyles.bodyBold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${caseFile.categoryLabel}:',
              style: AppTextStyles.fieldLabel,
            ),
            const SizedBox(height: 4),
            Text(
              caseFile.title,
              style: AppTextStyles.bodyBold,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (caseFile.subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                caseFile.subtitle!,
                style: AppTextStyles.bodyMuted,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
