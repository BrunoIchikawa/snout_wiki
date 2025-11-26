import 'case_file.dart';

class MusicFile extends CaseFile {
  final String context;
  final String mood;
  final String instrumentation;
  final String notes;

  MusicFile({
    required super.id,
    required super.code,
    required super.title,
    super.subtitle,
    super.tags,
    super.summary,
    super.description,
    super.updatedAt,
    super.isFavorite,
    this.context = '',
    this.mood = '',
    this.instrumentation = '',
    this.notes = '',
  }) : super(category: CaseCategory.musica);
}
