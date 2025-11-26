import 'case_file.dart';

class EasterEggFile extends CaseFile {
  final String locationHint;
  final String narrativeLink;
  final String discoverySteps;

  EasterEggFile({
    required super.id,
    required super.code,
    required super.title,
    super.subtitle,
    super.tags,
    super.summary,
    super.description,
    super.updatedAt,
    super.isFavorite,
    this.locationHint = '',
    this.narrativeLink = '',
    this.discoverySteps = '',
  }) : super(category: CaseCategory.easterEgg);
}
