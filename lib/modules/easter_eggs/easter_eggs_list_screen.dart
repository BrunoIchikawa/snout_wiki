import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/back_button.dart';
import '../../widgets/case_card.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/header_block.dart';
import '../../widgets/search_bar.dart';
import '../../widgets/section_header.dart';

class EasterEggsListScreen extends StatelessWidget {
  const EasterEggsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CasesProvider>();
    final items = provider.filtered(CaseCategory.easterEgg);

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
                      isActive: provider.favoritesOnly(CaseCategory.easterEgg),
                      onPressed: () => provider
                          .toggleFavoritesFilter(CaseCategory.easterEgg),
                    ),
                  ],
                ),
                SizeUtils.vSpaceMedium(),
                SnoutSearchBar(
                  onChanged: (query) =>
                      provider.setSearchQuery(CaseCategory.easterEgg, query),
                  initialValue: provider.searchQuery(CaseCategory.easterEgg),
                ),
                SizeUtils.vSpaceMedium(),
                const SectionHeader(
                  title: 'EASTER EGGS',
                  color: AppColors.sectionEasterEggs,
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
                              onTap: () =>
                                  context.go('/easter-eggs/${caseFile.id}'),
                              onFavoriteToggle: () => provider.toggleFavorite(
                                CaseCategory.easterEgg,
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
}
