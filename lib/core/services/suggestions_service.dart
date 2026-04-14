import 'package:shared_preferences/shared_preferences.dart';

/// A small service that persists and retrieves simple string suggestions
/// grouped by a key (e.g., "name", "email", "address").
class SuggestionsService {
  static const int _maxItemsPerKey = 40;

  final SharedPreferences _prefs;

  SuggestionsService._(this._prefs);

  static Future<SuggestionsService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return SuggestionsService._(prefs);
  }

  String _keyFor(String key) => 'suggestions_$key';

  List<String> getSuggestions(String key, [String? prefix]) {
    final items = _prefs.getStringList(_keyFor(key)) ?? <String>[];
    if (prefix == null || prefix.isEmpty) return List.unmodifiable(items);
    final p = prefix.toLowerCase();
    return items.where((s) => s.toLowerCase().contains(p)).toList(growable: false);
  }

  Future<void> addSuggestion(String key, String value) async {
    if (value.trim().isEmpty) return;
    final k = _keyFor(key);
    final current = _prefs.getStringList(k) ?? <String>[];
    final normalized = value.trim();

    // Keep unique and most-recent-first
    final List<String> newList = [normalized, ...current.where((c) => c != normalized)];
    if (newList.length > _maxItemsPerKey) newList.removeRange(_maxItemsPerKey, newList.length);
    await _prefs.setStringList(k, newList);
  }

  Future<void> clearKey(String key) async => _prefs.remove(_keyFor(key));
}
