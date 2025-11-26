import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/size_utils.dart';
import '../../widgets/back_button.dart';
import '../../widgets/header_block.dart';

class EquipeMainScreen extends StatelessWidget {
  const EquipeMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final members = [
      _TeamMember(
        name: 'Bruno Silva',
        role: 'Game Design',
        description:
            'Responsável por estruturar mecânicas investigativas e puzzles ambientais.',
      ),
      _TeamMember(
        name: 'Camila Torres',
        role: 'Arte & UI',
        description:
            'Define a identidade vintage, texturas de papel e ícones de interface.',
      ),
      _TeamMember(
        name: 'Rafael Mendes',
        role: 'Programação',
        description:
            'Implementação das interações, estados e integração com áudio.',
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
                Text(
                  'EQUIPE DE DESENVOLVIMENTO',
                  style: AppTextStyles.sectionTitle
                      .copyWith(color: AppColors.textOnDark),
                ),
                SizeUtils.vSpaceMedium(),
                ...members.map(_TeamCard.new),
                SizeUtils.vSpaceLarge(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TeamMember {
  _TeamMember({
    required this.name,
    required this.role,
    required this.description,
  });

  final String name;
  final String role;
  final String description;
}

class _TeamCard extends StatelessWidget {
  const _TeamCard(this.member);

  final _TeamMember member;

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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.sectionTeam,
              child: Text(
                member.name.isNotEmpty
                    ? member.name[0].toUpperCase()
                    : '?',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.textOnDark,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: AppTextStyles.sectionTitle,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    member.role,
                    style: AppTextStyles.fieldLabel,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    member.description,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
