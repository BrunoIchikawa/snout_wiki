import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/models/music_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class MusicaDetalheScreen extends StatelessWidget {
  const MusicaDetalheScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CasesProvider>();
    final music =
        provider.getById(CaseCategory.musica, id) as MusicFile?;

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
          child: music == null
              ? const Center(child: Text('Música não encontrada'))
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
                      _MusicHeader(music: music),
                      SizeUtils.vSpaceMedium(),
                      _Section(
                        title: 'CONTEXTO',
                        content: music.context,
                      ),
                      _Section(
                        title: 'CLIMA E NOTAS',
                        content: music.mood,
                      ),
                      _Section(
                        title: 'INSTRUMENTAÇÃO',
                        content: music.instrumentation,
                      ),
                      _Section(
                        title: 'OBSERVAÇÕES',
                        content: music.notes,
                      ),
                      const SizedBox(height: 12),
                      const _AudioPlaceholder(),
                      SizeUtils.vSpaceLarge(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _MusicHeader extends StatelessWidget {
  const _MusicHeader({required this.music});

  final MusicFile music;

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
              color: AppColors.sectionMusic,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'ARQUIVO: ${music.code}',
              style: AppTextStyles.badge,
            ),
          ),
          const SizedBox(height: 12),
          Text('MÚSICA', style: AppTextStyles.fieldLabel),
          const SizedBox(height: 4),
          Text(
            music.title.toUpperCase(),
            style: AppTextStyles.sectionTitle,
          ),
          if (music.subtitle != null) ...[
            const SizedBox(height: 4),
            Text(music.subtitle!, style: AppTextStyles.bodyMuted),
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

class _AudioPlaceholder extends StatelessWidget {
  const _AudioPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundGradientTop.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: Row(
        children: [
          const Icon(Icons.play_circle_filled, color: AppColors.sectionMusic),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Player em breve',
              style: AppTextStyles.bodyMuted,
            ),
          ),
          Container(
            width: 90,
            height: 6,
            decoration: BoxDecoration(
              color: AppColors.borderSoft,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
