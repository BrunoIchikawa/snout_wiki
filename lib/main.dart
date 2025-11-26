import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/providers/cases_provider.dart';
import 'data/sample_data.dart';
import 'modules/easter_eggs/easter_egg_detalhe_screen.dart';
import 'modules/easter_eggs/easter_eggs_list_screen.dart';
import 'modules/equipe/equipe_main_screen.dart';
import 'modules/historia/historia_main_screen.dart';
import 'modules/home/home_menu_screen.dart';
import 'modules/mapas/mapas_main_screen.dart';
import 'modules/musicas/musica_detalhe_screen.dart';
import 'modules/musicas/musicas_list_screen.dart';
import 'modules/npcs/npc_detalhe_screen.dart';
import 'modules/npcs/npcs_list_screen.dart';
import 'modules/niveis/nivel_detalhe_screen.dart';
import 'modules/niveis/niveis_list_screen.dart';
import 'modules/personagens/personagem_detalhe_screen.dart';
import 'modules/personagens/personagens_list_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CasesProvider(sampleCasesByCategory),
      child: MaterialApp.router(
        title: 'Snout\'s Case',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        routerConfig: _router,
      ),
    );
  }
}

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeMenuScreen(),
    ),
    GoRoute(
      path: '/niveis',
      builder: (context, state) => const NiveisListScreen(),
    ),
    GoRoute(
      path: '/niveis/:id',
      builder: (context, state) =>
          NivelDetalheScreen(id: state.pathParameters['id'] ?? ''),
    ),
    GoRoute(
      path: '/npcs',
      builder: (context, state) => const NpcsListScreen(),
    ),
    GoRoute(
      path: '/npcs/:id',
      builder: (context, state) =>
          NpcDetalheScreen(id: state.pathParameters['id'] ?? ''),
    ),
    GoRoute(
      path: '/personagens',
      builder: (context, state) => const PersonagensListScreen(),
    ),
    GoRoute(
      path: '/personagens/:id',
      builder: (context, state) =>
          PersonagemDetalheScreen(id: state.pathParameters['id'] ?? ''),
    ),
    GoRoute(
      path: '/mapas',
      builder: (context, state) => const MapasMainScreen(),
    ),
    GoRoute(
      path: '/historia',
      builder: (context, state) => const HistoriaMainScreen(),
    ),
    GoRoute(
      path: '/musicas',
      builder: (context, state) => const MusicasListScreen(),
    ),
    GoRoute(
      path: '/musicas/:id',
      builder: (context, state) =>
          MusicaDetalheScreen(id: state.pathParameters['id'] ?? ''),
    ),
    GoRoute(
      path: '/easter-eggs',
      builder: (context, state) => const EasterEggsListScreen(),
    ),
    GoRoute(
      path: '/easter-eggs/:id',
      builder: (context, state) =>
          EasterEggDetalheScreen(id: state.pathParameters['id'] ?? ''),
    ),
    GoRoute(
      path: '/equipe',
      builder: (context, state) => const EquipeMainScreen(),
    ),
  ],
);
