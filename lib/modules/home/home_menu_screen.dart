import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/folder_card.dart';
import '../../widgets/header_block.dart';

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cases = context.watch<CasesProvider>();

    final menuItems = [
      _MenuItem(
        title: 'Personagens',
        subtitle: '${cases.count(CaseCategory.personagem)} arquivos',
        color: AppColors.sectionCharacters,
        icon: Icons.person_pin_circle_rounded,
        route: '/personagens',
      ),
      _MenuItem(
        title: 'História',
        subtitle: 'Dossiê narrativo',
        color: AppColors.sectionStory,
        icon: Icons.menu_book_rounded,
        route: '/historia',
      ),
      _MenuItem(
        title: 'Níveis',
        subtitle: '${cases.count(CaseCategory.nivel)} arquivos',
        color: AppColors.sectionLevels,
        icon: Icons.map_rounded,
        route: '/niveis',
      ),
      _MenuItem(
        title: 'NPCs',
        subtitle: '${cases.count(CaseCategory.npc)} arquivos',
        color: AppColors.sectionNpcs,
        icon: Icons.people_alt_rounded,
        route: '/npcs',
      ),
      _MenuItem(
        title: 'Easter Eggs',
        subtitle: '${cases.count(CaseCategory.easterEgg)} arquivos',
        color: AppColors.sectionEasterEggs,
        icon: Icons.bubble_chart_outlined,
        route: '/easter-eggs',
      ),
      _MenuItem(
        title: 'Músicas',
        subtitle: '${cases.count(CaseCategory.musica)} arquivos',
        color: AppColors.sectionMusic,
        icon: Icons.library_music_rounded,
        route: '/musicas',
      ),
      _MenuItem(
        title: 'Mapas',
        subtitle: 'Estruturas principais',
        color: AppColors.sectionMaps,
        icon: Icons.map_outlined,
        route: '/mapas',
      ),
      _MenuItem(
        title: 'Desenvolvedores',
        subtitle: 'Equipe principal',
        color: AppColors.sectionTeam,
        icon: Icons.engineering_rounded,
        route: '/equipe',
      ),
    ];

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
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SizeUtils.horizontalPadding(context),
              vertical: SizeUtils.verticalPadding(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const HeaderBlock(),
                SizeUtils.vSpaceLarge(),
                GridView.builder(
                  itemCount: menuItems.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, index) {
                    final item = menuItems[index];
                    return FolderCard(
                      title: item.title,
                      subtitle: item.subtitle,
                      color: item.color,
                      icon: item.icon,
                      onTap: () => context.go(item.route),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuItem {
  _MenuItem({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.route,
  });

  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final String route;
}
