import 'package:event_time_table/data/shared_pref/shared_pref_impl.dart';
import 'package:event_time_table/domain/share_pref/shared_pref.dart';
import 'package:event_time_table/injection_container.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> setupStorage() async {
  final prefs = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharePref>(() => SharePrefImpl(prefs));
}
