# Snout's Wiki — Aplicativo Mobile Complementar (Flutter / Dart)

Aplicativo mobile complementar desenvolvido em **Flutter e Dart** para o jogo academico **Snout's Case**, criado pela equipe **4GINNOVATION** na ETEC Prof. Basilides de Godoy (2025).

## Objetivo

Oferecer aos jogadores um catalogo interativo e organizado em formato de arquivos de investigacao para consulta rapida de personagens, NPCs, niveis, mapas, trilha sonora, easter eggs, historia do universo do jogo e creditos da equipe.

## Minha Atuacao

Responsavel pelo desenvolvimento do aplicativo mobile em **Flutter/Dart**: estruturacao da arquitetura modular, gerenciamento de estado com `Provider`, configuracao de navegacao declarativa com `go_router`, tema visual customizado e telas de listagem e detalhe.

## Stack Tecnologica

- **Framework / Linguagem:** Flutter, Dart (SDK `^3.7.2`)
- **Roteamento:** `go_router` (`^14.3.0`)
- **Gerenciamento de Estado:** `provider` (`^6.1.2`)
- **Tipografia e UI:** `google_fonts` (`^6.2.1`) e sistema de tema customizado

## Arquitetura do Codigo

```text
snout_wiki/
├── pubspec.yaml
└── lib/
    ├── main.dart           # Bootstrap, Provider raiz e rotas go_router
    ├── core/
    │   ├── theme/          # Cores, estilos tipograficos e ThemeData
    │   └── utils/          # Utilitarios de responsividade
    ├── data/
    │   ├── models/         # Modelos tipados (CaseFile, CharacterFile, LevelFile, NpcFile, MusicFile, EasterEggFile)
    │   ├── providers/      # CasesProvider (ChangeNotifier)
    │   └── sample_data.dart
    ├── modules/            # Telas por dominio (home, personagens, npcs, niveis, mapas, musicas, easter_eggs, historia, equipe)
    └── widgets/            # Componentes reutilizaveis (CaseCard, BackButton)
```

## Como Executar Localmente

### Pre-requisitos
- Flutter SDK instalado (Dart `>= 3.7.2`)
- Emulador Android/iOS, dispositivo fisico ou navegador (Chrome)

### Passos
```bash
git clone https://github.com/BrunoIchikawa/snout_wiki.git
cd snout_wiki
flutter pub get
flutter run
```

## Repositorio Relacionado

- Portal institucional do estudio: [4ginnovation-site](https://github.com/BrunoIchikawa/4ginnovation-site)
