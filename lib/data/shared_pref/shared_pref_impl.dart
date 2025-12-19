import 'package:event_time_table/domain/share_pref/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharePrefImpl extends SharePref {
  static const _kLanguageKey = '_language_key_';
  static const _kBookmarkedKey = '_bookmarked_key_';

  final SharedPreferences _prefs;

  SharePrefImpl(this._prefs);

  @override
  List<int> get getBookmarked =>
      _prefs.getStringList(_kBookmarkedKey)?.map(int.parse).toList() ?? [];

  @override
  void setBookmarked({required int id}) {
    final list =
        _prefs.getStringList(_kBookmarkedKey)?.map(int.parse).toList() ?? [];
    if (list.contains(id)) {
      list.remove(id);
    } else {
      list.add(id);
    }
    _prefs.setStringList(
      _kBookmarkedKey,
      list.map((e) => e.toString()).toList(),
    );
  }

  @override
  Future<void> removeSession() async {
    await Future.wait([_prefs.remove(_kBookmarkedKey)]);
  }

  @override
  String? getLanguage() => _prefs.getString(_kLanguageKey);

  @override
  void setLanguage({required String languageCode}) =>
      _prefs.setString(_kLanguageKey, languageCode);
}
