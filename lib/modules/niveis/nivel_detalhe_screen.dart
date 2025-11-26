import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/models/level_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class NivelDetalheScreen extends StatelessWidget {
  const NivelDetalheScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CasesProvider>();
    final level =
        provider.getById(CaseCategory.nivel, id) as LevelFile?;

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
          child: level == null
              ? const Center(child: Text('Nível não encontrado'))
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
                      _CaseHeader(level: level),
                      SizeUtils.vSpaceMedium(),
                      _Section(
                        title: 'RESUMO DO CASO',
                        content: level.summary ?? 'Análise inicial do cenário.',
                      ),
                      _Section(
                        title: 'DESCRIÇÃO DO AMBIENTE',
                        content: level.environmentDescription,
                      ),
                      _Section(
                        title: 'OBJETIVOS DO JOGADOR',
                        content: level.objectives.join('\n• '),
                        prefixBullet: true,
                      ),
                      _Section(
                        title: 'NPCS PRESENTES / INIMIGOS / AMEAÇAS',
                        content: level.threats.join('\n• '),
                        prefixBullet: true,
                      ),
                      _Section(
                        title: 'DESAFIOS E PUZZLES',
                        content: level.puzzles.join('\n• '),
                        prefixBullet: true,
                      ),
                      _Section(
                        title: 'FLUXO DO NÍVEL',
                        content: level.flow,
                      ),
                      _Section(
                        title: 'ITENS IMPORTANTES / FOTOS',
                        content: level.importantItems.join('\n• '),
                        prefixBullet: true,
                      ),
                      _Section(
                        title: 'CONEXÃO COM A NARRATIVA',
                        content: level.narrativeConnection,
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

class _CaseHeader extends StatelessWidget {
  const _CaseHeader({required this.level});

  final LevelFile level;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.accentRed,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'CASO: ${level.code}',
                  style: AppTextStyles.fieldLabel.copyWith(
                    color: AppColors.textOnDark,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                level.title.toUpperCase(),
                style: AppTextStyles.sectionTitle,
              ),
              if (level.subtitle != null) ...[
                const SizedBox(height: 4),
                Text(level.subtitle!, style: AppTextStyles.bodyMuted),
              ],
            ],
          ),
        ),
        Positioned(
          right: 12,
          top: -4,
          child: Transform.rotate(
            angle: -0.04,
            child: Container(
              width: 140,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF5AA),
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 6,
                    offset: const Offset(1, 4),
                  ),
                ],
              ),
              child: Text(
                level.postItNote ?? 'Anotação rápida.',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.accentBrown,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.content,
    this.prefixBullet = false,
  });

  final String title;
  final String content;
  final bool prefixBullet;

  @override
  Widget build(BuildContext context) {
    final display = prefixBullet && content.isNotEmpty
        ? '• $content'
        : content.isEmpty
            ? 'Ainda não documentado.'
            : content;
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
              display,
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    );
  }
}
