import 'case_file.dart';

class NpcFile extends CaseFile {
  final String status;
  final String demeanor;
  final List<String> quotes;
  final String credibility;
  final String? postItNote;

  NpcFile({
    required super.id,
    required super.code,
    required super.title,
    super.subtitle,
    super.tags,
    super.summary,
    super.description,
    super.location,
    super.role,
    super.updatedAt,
    super.isFavorite,
    this.status = '',
    this.demeanor = '',
    this.quotes = const [],
    this.credibility = 'Médio',
    this.postItNote,
  }) : super(category: CaseCategory.npc);
}
