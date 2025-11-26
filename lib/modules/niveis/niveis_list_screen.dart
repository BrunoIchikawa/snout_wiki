import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/back_button.dart';
import '../../widgets/case_card.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/header_block.dart';
import '../../widgets/search_bar.dart';
import '../../widgets/section_header.dart';
import '../../core/theme/app_text_styles.dart';

class NiveisListScreen extends StatelessWidget {
  const NiveisListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CasesProvider>();
    final items = provider.filtered(CaseCategory.nivel);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundGradientTop,
              AppColors.backgroundGradientBottom,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeUtils.horizontalPadding(context),
              vertical: SizeUtils.verticalPadding(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderBlock(),
                SizeUtils.vSpaceMedium(),
                Row(
                  children: [
                    const SnoutBackButton(),
                    const Spacer(),
                    FavoriteButton(
                      isActive: provider.favoritesOnly(CaseCategory.nivel),
                      onPressed: () =>
                          provider.toggleFavoritesFilter(CaseCategory.nivel),
                    ),
                  ],
                ),
                SizeUtils.vSpaceMedium(),
                SnoutSearchBar(
                  onChanged: (query) =>
                      provider.setSearchQuery(CaseCategory.nivel, query),
                  initialValue: provider.searchQuery(CaseCategory.nivel),
                ),
                SizeUtils.vSpaceMedium(),
                const SectionHeader(
                  title: 'NÍVEIS',
                  color: AppColors.sectionLevels,
                ),
                SizeUtils.vSpaceMedium(),
                Expanded(
                  child: items.isEmpty
                      ? Center(
                          child: Text(
                            'Nenhum caso encontrado.',
                            style: AppTextStyles.bodyMuted,
                          ),
                        )
                      : GridView.builder(
                          itemCount: items.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.78,
                          ),
                          itemBuilder: (context, index) {
                            final caseFile = items[index];
                            return CaseCard(
                              caseFile: caseFile,
                              onTap: () => _goToDetail(context, caseFile.id),
                              onFavoriteToggle: () => provider.toggleFavorite(
                                CaseCategory.nivel,
                                caseFile.id,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _goToDetail(BuildContext context, String id) {
    context.go('/niveis/$id');
  }
}
