import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class MapasMainScreen extends StatelessWidget {
  const MapasMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                Container(
                  width: double.infinity,
                  height: 240,
                  decoration: BoxDecoration(
                    color: AppColors.paper,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.borderSoft),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'Mapa principal (placeholder)',
                      style: AppTextStyles.bodyMuted,
                    ),
                  ),
                ),
                SizeUtils.vSpaceMedium(),
                Text(
                  'Estrutura dos Mapas',
                  style: AppTextStyles.sectionTitle.copyWith(
                    color: AppColors.textOnDark,
                  ),
                ),
                SizeUtils.vSpaceSmall(),
                Text(
                  'Cada mapa representa uma camada da investigação: áreas urbanas, zonas industriais e trechos costeiros. '
                  'As rotas incluem entradas alternativas, pontos de observação e saídas seguras.',
                  style: AppTextStyles.body,
                ),
                SizeUtils.vSpaceMedium(),
                Text(
                  'Notas rápidas',
                  style: AppTextStyles.fieldLabel.copyWith(
                    color: AppColors.textOnDark,
                  ),
                ),
                SizeUtils.vSpaceSmall(),
                Text(
                  '• Inserir diagrama com rotas dos NPCs.\n'
                  '• Marcar pontos de coleta de evidências.\n'
                  '• Destacar áreas com vigilância reforçada.',
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
