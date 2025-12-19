import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:event_time_table/domain/share_pref/shared_pref.dart';
import 'package:event_time_table/injection_container.dart';

part 'locale_notifier.g.dart';

@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  @override
  Locale build() {
    final sharePref = getIt.get<SharePref>();
    final code = sharePref.getLanguage();
    return code != null ? Locale(code) : const Locale('en');
  }

  void setLocale(Locale locale) {
    state = locale;
    final sharePref = getIt.get<SharePref>();
    sharePref.setLanguage(languageCode: locale.languageCode);
  }
}
