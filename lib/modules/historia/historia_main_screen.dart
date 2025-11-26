import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class HistoriaMainScreen extends StatelessWidget {
  const HistoriaMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      _HistoriaSection(
        title: 'Visão Geral da Narrativa',
        body:
            'Jessica Campos revisita um caso antigo que voltou à superfície após um novo incidente em São Domingues. '
            'Pistas se conectam a um experimento chamado “Snout”, envolvendo desaparecidos e mensagens cifradas.',
      ),
      _HistoriaSection(
        title: 'Abertura do Caso',
        body:
            'Uma fita cassete anônima chega ao departamento com coordenadas e um recado: “volte ao início”. '
            'Jessica coleta arquivos antigos e monta um quadro investigativo.',
      ),
      _HistoriaSection(
        title: 'Evolução das Pistas',
        body:
            'Novos informantes surgem, mas testemunhos são contraditórios. Documentos recuperados apontam para um laboratório '
            'improvisado no distrito industrial e uma série de fotos queimadas de crianças com narizes marcados.',
      ),
      _HistoriaSection(
        title: 'Conexões Emocionais',
        body:
            'O caso mexe com memórias de infância de Jessica e a relação com o irmão desaparecido. '
            'A cidade inteira parece guardar segredos relacionados à operação Snout.',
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderBlock(),
                SizeUtils.vSpaceMedium(),
                const SnoutBackButton(),
                SizeUtils.vSpaceMedium(),
                ...sections,
                SizeUtils.vSpaceLarge(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HistoriaSection extends StatelessWidget {
  const _HistoriaSection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderSoft),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toUpperCase(),
              style: AppTextStyles.sectionTitle,
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    );
  }
}
