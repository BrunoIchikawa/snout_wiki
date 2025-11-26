import 'case_file.dart';

class CharacterFile extends CaseFile {
  final String affiliation;
  final String skills;
  final String significance;

  CharacterFile({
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
    this.affiliation = '',
    this.skills = '',
    this.significance = '',
  }) : super(category: CaseCategory.personagem);
}
