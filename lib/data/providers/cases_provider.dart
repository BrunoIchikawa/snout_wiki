import 'package:flutter/foundation.dart';

import '../models/case_file.dart';

class CasesProvider extends ChangeNotifier {
  CasesProvider(Map<CaseCategory, List<CaseFile>> initialData)
      : _casesByCategory = {
          for (final entry in initialData.entries)
            entry.key: List<CaseFile>.from(entry.value)
        };

  final Map<CaseCategory, List<CaseFile>> _casesByCategory;
  final Map<CaseCategory, String> _searchQueries = {};
  final Map<CaseCategory, bool> _favoritesFilter = {};

  List<CaseFile> all(CaseCategory category) =>
      List.unmodifiable(_casesByCategory[category] ?? []);

  List<CaseFile> filtered(CaseCategory category) {
    final query = (_searchQueries[category] ?? '').toLowerCase();
    final showFavorites = favoritesOnly(category);
    final items = _casesByCategory[category] ?? [];

    return items.where((caseFile) {
      if (showFavorites && !caseFile.isFavorite) {
        return false;
      }
      if (query.isEmpty) return true;

      final haystack = StringBuffer()
        ..write(caseFile.title.toLowerCase())
        ..write(caseFile.subtitle?.toLowerCase() ?? '')
        ..writeAll(caseFile.tags.map((e) => e.toLowerCase()));

      return haystack.toString().contains(query);
    }).toList();
  }

  void toggleFavorite(CaseCategory category, String id) {
    final items = _casesByCategory[category];
    if (items == null) return;
    final index = items.indexWhere((c) => c.id == id);
    if (index == -1) return;

    items[index].isFavorite = !items[index].isFavorite;
    notifyListeners();
  }

  void setSearchQuery(CaseCategory category, String query) {
    _searchQueries[category] = query;
    notifyListeners();
  }

  void toggleFavoritesFilter(CaseCategory category) {
    final current = _favoritesFilter[category] ?? false;
    _favoritesFilter[category] = !current;
    notifyListeners();
  }

  bool favoritesOnly(CaseCategory category) => _favoritesFilter[category] ?? false;

  String searchQuery(CaseCategory category) => _searchQueries[category] ?? '';

  CaseFile? getById(CaseCategory category, String id) {
    final items = _casesByCategory[category];
    if (items == null) return null;
    try {
      return items.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  int count(CaseCategory category) => _casesByCategory[category]?.length ?? 0;
}
