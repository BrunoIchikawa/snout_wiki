enum CaseCategory {
  nivel,
  npc,
  personagem,
  musica,
  easterEgg,
  historia,
  mapa,
  equipe,
}

class CaseFile {
  final String id;
  final String code;
  final String title;
  final CaseCategory category;
  final String? subtitle;
  final String? location;
  final String? role;
  final List<String> tags;
  final String? summary;
  final String? description;
  bool isFavorite;
  final DateTime? updatedAt;

  CaseFile({
    required this.id,
    required this.code,
    required this.title,
    required this.category,
    this.subtitle,
    this.location,
    this.role,
    this.tags = const [],
    this.summary,
    this.description,
    this.updatedAt,
    this.isFavorite = false,
  });

  String get categoryLabel {
    switch (category) {
      case CaseCategory.nivel:
        return 'NÍVEL';
      case CaseCategory.npc:
        return 'NPC';
      case CaseCategory.personagem:
        return 'PERSONAGEM';
      case CaseCategory.musica:
        return 'MÚSICA';
      case CaseCategory.easterEgg:
        return 'EASTER EGG';
      case CaseCategory.historia:
        return 'HISTÓRIA';
      case CaseCategory.mapa:
        return 'MAPA';
      case CaseCategory.equipe:
        return 'EQUIPE';
    }
  }
}
