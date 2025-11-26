import 'case_file.dart';

class LevelFile extends CaseFile {
  final String environmentDescription;
  final List<String> objectives;
  final List<String> threats;
  final List<String> puzzles;
  final String flow;
  final List<String> importantItems;
  final String narrativeConnection;
  final String? postItNote;

  LevelFile({
    required super.id,
    required super.code,
    required super.title,
    super.subtitle,
    super.tags,
    super.summary,
    super.description,
    super.updatedAt,
    super.isFavorite,
    this.environmentDescription = '',
    this.objectives = const [],
    this.threats = const [],
    this.puzzles = const [],
    this.flow = '',
    this.importantItems = const [],
    this.narrativeConnection = '',
    this.postItNote,
  }) : super(category: CaseCategory.nivel);
}
