import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../data/models/case_file.dart';
import '../../data/models/npc_file.dart';
import '../../data/providers/cases_provider.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class NpcDetalheScreen extends StatelessWidget {
  const NpcDetalheScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CasesProvider>();
    final npc = provider.getById(CaseCategory.npc, id) as NpcFile?;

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
          child: npc == null
              ? const Center(child: Text('NPC não encontrado'))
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
                      _NpcHeader(npc: npc),
                      SizeUtils.vSpaceMedium(),
                      _Section(
                        title: 'INFORMAÇÕES GERAIS',
                        content:
                            'Status: ${npc.status}\nLocalização: ${npc.location ?? 'Desconhecida'}\nFunção: ${npc.role ?? 'Não registrada'}',
                      ),
                      _Section(
                        title: 'DESCRIÇÃO',
                        content:
                            npc.summary ?? npc.description ?? 'Sem descrição.',
                      ),
                      _Section(
                        title: 'COMPORTAMENTO E APARÊNCIA',
                        content: npc.demeanor.isNotEmpty
                            ? npc.demeanor
                            : 'Observação pendente.',
                      ),
                      if (npc.quotes.isNotEmpty)
                        _Section(
                          title: 'CITAÇÕES REGISTRADAS',
                          content: npc.quotes.map((q) => '“$q”').join('\n'),
                        ),
                      _Section(
                        title: 'NÍVEL DE CREDIBILIDADE',
                        content: npc.credibility,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          'Investigadora: Jessica Campos | Data: ${_formatDate(npc.updatedAt)}',
                          style: AppTextStyles.bodyMuted,
                        ),
                      ),
                      SizeUtils.vSpaceLarge(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '—';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}

class _NpcHeader extends StatelessWidget {
  const _NpcHeader({required this.npc});

  final NpcFile npc;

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
              Row(
                children: [
                  Text(
                    '#${npc.code}',
                    style: AppTextStyles.fieldLabel,
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.sectionNpcs,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'ARQUIVO DE INVESTIGAÇÃO',
                      style: AppTextStyles.badge,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'SUJEITO',
                style: AppTextStyles.fieldLabel,
              ),
              const SizedBox(height: 4),
              Text(
                npc.title.toUpperCase(),
                style: AppTextStyles.sectionTitle,
              ),
              if (npc.subtitle != null) ...[
                const SizedBox(height: 4),
                Text(npc.subtitle!, style: AppTextStyles.bodyMuted),
              ],
            ],
          ),
        ),
        Positioned(
          right: 12,
          top: -4,
          child: Transform.rotate(
            angle: -0.05,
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
                npc.postItNote ?? 'Anotação rápida.',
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
