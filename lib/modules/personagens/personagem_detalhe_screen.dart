import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/models/character_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class PersonagemDetalheScreen extends StatelessWidget {
  const PersonagemDetalheScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CasesProvider>();
    final character =
        provider.getById(CaseCategory.personagem, id) as CharacterFile?;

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
          child: character == null
              ? const Center(child: Text('Personagem não encontrado'))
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
                      _CharacterHeader(character: character),
                      SizeUtils.vSpaceMedium(),
                      _Section(
                        title: 'RESUMO',
                        content: character.summary ?? 'Sem resumo registrado.',
                      ),
                      _Section(
                        title: 'AFILIAÇÃO',
                        content: character.affiliation.isNotEmpty
                            ? character.affiliation
                            : 'Indefinida',
                      ),
                      _Section(
                        title: 'HABILIDADES',
                        content: character.skills.isNotEmpty
                            ? character.skills
                            : 'Não registradas',
                      ),
                      _Section(
                        title: 'PAPEL NA INVESTIGAÇÃO',
                        content: character.significance.isNotEmpty
                            ? character.significance
                            : 'Aguardando detalhes.',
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

class _CharacterHeader extends StatelessWidget {
  const _CharacterHeader({required this.character});

  final CharacterFile character;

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
              color: AppColors.sectionCharacters,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'ARQUIVO: ${character.code}',
              style: AppTextStyles.badge,
            ),
          ),
          const SizedBox(height: 12),
          Text('IDENTIDADE', style: AppTextStyles.fieldLabel),
          const SizedBox(height: 4),
          Text(
            character.title.toUpperCase(),
            style: AppTextStyles.sectionTitle,
          ),
          if (character.subtitle != null) ...[
            const SizedBox(height: 4),
            Text(character.subtitle!, style: AppTextStyles.bodyMuted),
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
              content,
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    );
  }
}
