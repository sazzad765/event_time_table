abstract class SharePref {
  List<int> get getBookmarked;

  void setBookmarked({required int id});

  Future<void> removeSession();

  String? getLanguage();

  void setLanguage({required String languageCode});
}
