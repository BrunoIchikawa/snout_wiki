import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/models/easter_egg_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class EasterEggDetalheScreen extends StatelessWidget {
  const EasterEggDetalheScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CasesProvider>();
    final egg =
        provider.getById(CaseCategory.easterEgg, id) as EasterEggFile?;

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
          child: egg == null
              ? const Center(child: Text('Easter Egg não encontrado'))
              : SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeUtils.horizontalPadding(context),
                    vertical: SizeUtils.verticalPadding(context),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HeaderBlock(),
                      SizeUtils.vSpaceMedium(),
                      const SnoutBackButton(),
                      SizeUtils.vSpaceMedium(),
                      _EggHeader(egg: egg),
                      SizeUtils.vSpaceMedium(),
                      _Section(
                        title: 'LOCALIZAÇÃO',
                        content: egg.locationHint,
                      ),
                      _Section(
                        title: 'EXPLICAÇÃO',
                        content: egg.summary ?? egg.description ?? 'Sem resumo.',
                      ),
                      _Section(
                        title: 'PASSOS PARA DESCOBRIR',
                        content: egg.discoverySteps,
                      ),
                      _Section(
                        title: 'LIGAÇÃO COM A NARRATIVA',
                        content: egg.narrativeLink,
                      ),
                      SizeUtils.vSpaceLarge(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _EggHeader extends StatelessWidget {
  const _EggHeader({required this.egg});

  final EasterEggFile egg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderSoft),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.sectionEasterEggs,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'ARQUIVO: ${egg.code}',
              style: AppTextStyles.badge,
            ),
          ),
          const SizedBox(height: 12),
          Text('EASTER EGG', style: AppTextStyles.fieldLabel),
          const SizedBox(height: 4),
          Text(
            egg.title.toUpperCase(),
            style: AppTextStyles.sectionTitle,
          ),
          if (egg.subtitle != null) ...[
            const SizedBox(height: 4),
            Text(egg.subtitle!, style: AppTextStyles.bodyMuted),
          ],
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.content});

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.paperSoft,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.borderSoft),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.fieldLabel),
            const SizedBox(height: 6),
            Text(
              content.isNotEmpty ? content : 'Sem detalhes.',
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    );
  }
}
